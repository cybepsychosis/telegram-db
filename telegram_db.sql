SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

CREATE TABLE users (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	uuid VARCHAR(36), 
	username VARCHAR(50), 
	phone_number VARCHAR(20) NOT NULL, 
	hashed_password VARCHAR(255) NOT NULL, 
	full_name VARCHAR(100), 
	bio VARCHAR(255), 
	profile_photo_url VARCHAR(512), 
	birthday DATETIME, 
	privacy_show_birthday_year BOOL, 
	is_active BOOL, 
	is_verified BOOL, 
	is_admin BOOL, 
	is_bot BOOL, 
	is_premium BOOL, 
	premium_expiry DATETIME, 
	status_emoji_id INTEGER, 
	privacy_show_photo ENUM('EVERYBODY','CONTACTS','NOBODY'), 
	privacy_show_last_seen ENUM('EVERYBODY','CONTACTS','NOBODY'), 
	privacy_allow_forwarding BOOL, 
	privacy_show_phone ENUM('EVERYBODY','CONTACTS','NOBODY'), 
	is_banned BOOL, 
	is_frozen BOOL, 
	ban_reason VARCHAR(255), 
	ban_expires_at DATETIME, 
	can_send_messages BOOL, 
	can_create_chats BOOL, 
	can_write_first BOOL, 
	restriction_expires_at DATETIME, 
	last_seen DATETIME, 
	created_at DATETIME, 
	PRIMARY KEY (id)
);
CREATE UNIQUE INDEX ix_users_phone_number ON users (phone_number);
CREATE INDEX ix_users_id ON users (id);
CREATE UNIQUE INDEX ix_users_username ON users (username);
CREATE UNIQUE INDEX ix_users_uuid ON users (uuid);
CREATE TABLE user_blocks (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	blocker_id INTEGER, 
	blocked_id INTEGER, 
	created_at DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(blocker_id) REFERENCES users (id), 
	FOREIGN KEY(blocked_id) REFERENCES users (id)
);
CREATE INDEX ix_user_blocks_blocked_id ON user_blocks (blocked_id);
CREATE INDEX ix_user_blocks_blocker_id ON user_blocks (blocker_id);
CREATE INDEX ix_user_blocks_id ON user_blocks (id);
CREATE TABLE chats (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	uuid VARCHAR(36), 
	type ENUM('PRIVATE','GROUP','CHANNEL','SAVED_MESSAGES') NOT NULL, 
	name VARCHAR(100), 
	description VARCHAR(512), 
	username VARCHAR(50), 
	photo_url VARCHAR(512), 
	is_public BOOL, 
	can_members_send_messages BOOL, 
	allow_forwarding BOOL, 
	pinned_message_id INTEGER, 
	created_at DATETIME, 
	creator_id INTEGER, 
	PRIMARY KEY (id), 
	FOREIGN KEY(creator_id) REFERENCES users (id)
);
CREATE INDEX ix_chats_id ON chats (id);
CREATE UNIQUE INDEX ix_chats_username ON chats (username);
CREATE UNIQUE INDEX ix_chats_uuid ON chats (uuid);
CREATE TABLE user_sessions (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	uuid VARCHAR(36), 
	user_id INTEGER, 
	token VARCHAR(512), 
	device_name VARCHAR(100), 
	device_type VARCHAR(20), 
	ip_address VARCHAR(45), 
	last_active DATETIME, 
	is_active BOOL, 
	PRIMARY KEY (id), 
	FOREIGN KEY(user_id) REFERENCES users (id)
);
CREATE UNIQUE INDEX ix_user_sessions_uuid ON user_sessions (uuid);
CREATE INDEX ix_user_sessions_user_id ON user_sessions (user_id);
CREATE INDEX ix_user_sessions_id ON user_sessions (id);
CREATE UNIQUE INDEX ix_user_sessions_token ON user_sessions (token);
CREATE TABLE chat_folders (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	uuid VARCHAR(36), 
	user_id INTEGER, 
	title VARCHAR(64) NOT NULL, 
	icon VARCHAR(32), 
	`order` INTEGER, 
	created_at DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(user_id) REFERENCES users (id)
);
CREATE UNIQUE INDEX ix_chat_folders_uuid ON chat_folders (uuid);
CREATE INDEX ix_chat_folders_user_id ON chat_folders (user_id);
CREATE INDEX ix_chat_folders_id ON chat_folders (id);
CREATE TABLE bots (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	user_id INTEGER, 
	owner_id INTEGER, 
	token VARCHAR(100), 
	description TEXT, 
	webhook_url VARCHAR(512), 
	PRIMARY KEY (id), 
	FOREIGN KEY(user_id) REFERENCES users (id), 
	FOREIGN KEY(owner_id) REFERENCES users (id)
);
CREATE INDEX ix_bots_owner_id ON bots (owner_id);
CREATE UNIQUE INDEX ix_bots_token ON bots (token);
CREATE INDEX ix_bots_id ON bots (id);
CREATE UNIQUE INDEX ix_bots_user_id ON bots (user_id);
CREATE TABLE api_applications (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	api_hash VARCHAR(64), 
	owner_id INTEGER, 
	title VARCHAR(100), 
	short_name VARCHAR(50), 
	created_at DATETIME, 
	PRIMARY KEY (id), 
	UNIQUE (api_hash), 
	FOREIGN KEY(owner_id) REFERENCES users (id)
);
CREATE INDEX ix_api_applications_id ON api_applications (id);
CREATE INDEX ix_api_applications_owner_id ON api_applications (owner_id);
CREATE TABLE emoji_packs (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	uuid VARCHAR(36), 
	owner_id INTEGER, 
	name VARCHAR(64), 
	title VARCHAR(128), 
	is_premium BOOL, 
	created_at DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(owner_id) REFERENCES users (id)
);
CREATE INDEX ix_emoji_packs_owner_id ON emoji_packs (owner_id);
CREATE UNIQUE INDEX ix_emoji_packs_name ON emoji_packs (name);
CREATE INDEX ix_emoji_packs_id ON emoji_packs (id);
CREATE UNIQUE INDEX ix_emoji_packs_uuid ON emoji_packs (uuid);
CREATE TABLE sticker_sets (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	uuid VARCHAR(36), 
	owner_id INTEGER, 
	name VARCHAR(64), 
	title VARCHAR(128), 
	is_animated BOOL, 
	is_video BOOL, 
	is_official BOOL, 
	created_at DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(owner_id) REFERENCES users (id)
);
CREATE UNIQUE INDEX ix_sticker_sets_name ON sticker_sets (name);
CREATE INDEX ix_sticker_sets_id ON sticker_sets (id);
CREATE INDEX ix_sticker_sets_owner_id ON sticker_sets (owner_id);
CREATE UNIQUE INDEX ix_sticker_sets_uuid ON sticker_sets (uuid);
CREATE TABLE chat_members (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	chat_id INTEGER, 
	user_id INTEGER, 
	`role` VARCHAR(20), 
	custom_title VARCHAR(64), 
	can_change_info BOOL, 
	can_delete_messages BOOL, 
	can_ban_users BOOL, 
	can_invite_users BOOL, 
	can_pin_messages BOOL, 
	can_manage_stories BOOL, 
	can_manage_video_chats BOOL, 
	can_promote_members BOOL, 
	is_anonymous BOOL, 
	joined_at DATETIME, 
	last_read_message_id INTEGER, 
	mute_until DATETIME, 
	is_banned BOOL, 
	is_pinned BOOL, 
	pin_order INTEGER, 
	is_archived BOOL, 
	history_cleared_at DATETIME, 
	wallpaper_url VARCHAR(512), 
	PRIMARY KEY (id), 
	FOREIGN KEY(chat_id) REFERENCES chats (id), 
	FOREIGN KEY(user_id) REFERENCES users (id)
);
CREATE INDEX ix_chat_members_id ON chat_members (id);
CREATE TABLE invite_links (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	chat_id INTEGER, 
	token VARCHAR(100), 
	max_uses INTEGER, 
	uses INTEGER, 
	expires_at DATETIME, 
	created_at DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(chat_id) REFERENCES chats (id)
);
CREATE INDEX ix_invite_links_id ON invite_links (id);
CREATE UNIQUE INDEX ix_invite_links_token ON invite_links (token);
CREATE TABLE folder_chats (
	folder_id INTEGER NOT NULL, 
	chat_id INTEGER NOT NULL, 
	PRIMARY KEY (folder_id, chat_id), 
	FOREIGN KEY(folder_id) REFERENCES chat_folders (id) ON DELETE CASCADE, 
	FOREIGN KEY(chat_id) REFERENCES chats (id) ON DELETE CASCADE
);
CREATE TABLE premium_emojis (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	pack_id INTEGER, 
	file_id VARCHAR(255) NOT NULL, 
	emoji_char VARCHAR(16), 
	`order` INTEGER, 
	created_at DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(pack_id) REFERENCES emoji_packs (id)
);
CREATE INDEX ix_premium_emojis_id ON premium_emojis (id);
CREATE INDEX ix_premium_emojis_pack_id ON premium_emojis (pack_id);
CREATE TABLE stickers (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	sticker_set_id INTEGER, 
	file_id VARCHAR(255) NOT NULL, 
	emoji VARCHAR(16), 
	`order` INTEGER, 
	created_at DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(sticker_set_id) REFERENCES sticker_sets (id)
);
CREATE INDEX ix_stickers_id ON stickers (id);
CREATE INDEX ix_stickers_sticker_set_id ON stickers (sticker_set_id);
CREATE TABLE messages (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	uuid VARCHAR(36), 
	chat_id INTEGER, 
	sender_id INTEGER, 
	sticker_id INTEGER, 
	content TEXT, 
	is_system BOOL, 
	system_action VARCHAR(50), 
	is_edited BOOL, 
	is_deleted BOOL, 
	is_pinned BOOL, 
	sender_custom_title VARCHAR(64), 
	is_from_chat BOOL, 
	link_preview TEXT, 
	reply_to_message_id INTEGER, 
	forward_from_user_id INTEGER, 
	forward_from_chat_id INTEGER, 
	forward_date DATETIME, 
	created_at DATETIME, 
	updated_at DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(chat_id) REFERENCES chats (id), 
	FOREIGN KEY(sender_id) REFERENCES users (id), 
	FOREIGN KEY(sticker_id) REFERENCES stickers (id), 
	FOREIGN KEY(reply_to_message_id) REFERENCES messages (id), 
	FOREIGN KEY(forward_from_user_id) REFERENCES users (id), 
	FOREIGN KEY(forward_from_chat_id) REFERENCES chats (id)
);
CREATE INDEX ix_messages_id ON messages (id);
CREATE UNIQUE INDEX ix_messages_uuid ON messages (uuid);
CREATE INDEX ix_messages_sender_id ON messages (sender_id);
CREATE INDEX ix_messages_chat_id ON messages (chat_id);
CREATE TABLE saved_messages (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	user_id INTEGER, 
	message_id INTEGER, 
	origin_chat_id INTEGER, 
	created_at DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(user_id) REFERENCES users (id), 
	FOREIGN KEY(message_id) REFERENCES messages (id), 
	FOREIGN KEY(origin_chat_id) REFERENCES chats (id)
);
CREATE INDEX ix_saved_messages_origin_chat_id ON saved_messages (origin_chat_id);
CREATE INDEX ix_saved_messages_id ON saved_messages (id);
CREATE INDEX ix_saved_messages_user_id ON saved_messages (user_id);
CREATE INDEX ix_saved_messages_message_id ON saved_messages (message_id);
CREATE TABLE attachments (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	message_id INTEGER, 
	file_type VARCHAR(50), 
	file_name VARCHAR(255), 
	file_path VARCHAR(512), 
	file_size INTEGER, 
	mime_type VARCHAR(100), 
	created_at DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(message_id) REFERENCES messages (id)
);
CREATE INDEX ix_attachments_id ON attachments (id);
CREATE TABLE reactions (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	message_id INTEGER, 
	user_id INTEGER, 
	emoji VARCHAR(10), 
	created_at DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(message_id) REFERENCES messages (id), 
	FOREIGN KEY(user_id) REFERENCES users (id)
);
CREATE INDEX ix_reactions_id ON reactions (id);
CREATE TABLE user_message_deletions (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	user_id INTEGER, 
	message_id INTEGER, 
	created_at DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(user_id) REFERENCES users (id), 
	FOREIGN KEY(message_id) REFERENCES messages (id)
);
CREATE INDEX ix_user_message_deletions_user_id ON user_message_deletions (user_id);
CREATE INDEX ix_user_message_deletions_message_id ON user_message_deletions (message_id);
CREATE INDEX ix_user_message_deletions_id ON user_message_deletions (id);
CREATE TABLE message_read_records (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	message_id INTEGER, 
	user_id INTEGER, 
	read_at DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(message_id) REFERENCES messages (id), 
	FOREIGN KEY(user_id) REFERENCES users (id)
);
CREATE INDEX ix_message_read_records_message_id ON message_read_records (message_id);
CREATE INDEX ix_message_read_records_id ON message_read_records (id);
CREATE INDEX ix_message_read_records_user_id ON message_read_records (user_id);
CREATE TABLE stories (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	uuid VARCHAR(36), 
	user_id INTEGER, 
	media_url VARCHAR(512), 
	media_type VARCHAR(50), 
	caption TEXT, 
	from_message_id INTEGER, 
	created_at DATETIME, 
	expires_at DATETIME, 
	is_contacts_only BOOL, 
	PRIMARY KEY (id), 
	FOREIGN KEY(user_id) REFERENCES users (id), 
	FOREIGN KEY(from_message_id) REFERENCES messages (id)
);
CREATE INDEX ix_stories_id ON stories (id);
CREATE INDEX ix_stories_user_id ON stories (user_id);
CREATE UNIQUE INDEX ix_stories_uuid ON stories (uuid);
CREATE TABLE story_views (
	id INTEGER NOT NULL AUTO_INCREMENT, 
	story_id INTEGER, 
	user_id INTEGER, 
	viewed_at DATETIME, 
	PRIMARY KEY (id), 
	FOREIGN KEY(story_id) REFERENCES stories (id), 
	FOREIGN KEY(user_id) REFERENCES users (id)
);
CREATE INDEX ix_story_views_id ON story_views (id);
ALTER TABLE users ADD CONSTRAINT fk_user_status_emoji FOREIGN KEY(status_emoji_id) REFERENCES premium_emojis (id);
ALTER TABLE chats ADD CONSTRAINT fk_chat_pinned_message FOREIGN KEY(pinned_message_id) REFERENCES messages (id);

SET FOREIGN_KEY_CHECKS = 1;

-- Seed Data
INSERT INTO users (username, phone_number, hashed_password, full_name, is_admin, is_verified, uuid) 
VALUES ('admin', '+1234567890', '$2b$12$LQv3c1yqBWVHxkd0LpueCeQDZubIsfGY7LqN/O/O8D0I4v6k7k7eG', 'System Administrator', 1, 1, '550e8400-e29b-41d4-a716-446655440000');

-- BotFather
INSERT INTO users (username, phone_number, hashed_password, full_name, is_bot, is_verified, uuid)
VALUES ('BotFather', '0', 'bot_father_no_password', 'BotFather', 1, 1, '550e8400-e29b-41d4-a716-446655440001');

INSERT INTO bots (user_id, owner_id, token, description)
VALUES (2, 1, 'BOT_FATHER_TOKEN', 'I am the father of all bots. Use /newbot to create a new one.');

SET FOREIGN_KEY_CHECKS = 1;
