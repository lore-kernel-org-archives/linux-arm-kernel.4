Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4550E606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PXbYDRDN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFRnPv/d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0hdxFK586xvNZbow32L3YGxme9RbYzEBIE+FXiLTdcA=; b=PXbYDRDNVOaM0D
	6yUfbVTcPGC4H1Np5s/7FyT519f7k3Etqn62aSYtrJLeFpAQ6p/fawZoRI/QNX9xnc5o0HcOPjhMb
	gSXCnt0Sa0mwa4SnGFiBGvhnKKapkXbNP1Ff8p/k84dMwHRauaFl8Z2SSaxuPGkxWZll690WX3XIm
	Jd6aj0ScpLhUQt3/bh4zun6NiWYeooUddMPfgF3if90KJh2rk9qJ4gkeoQY23ZCA64w1NgsBB3/A4
	lODd+GIcBryHH38tdobAkZnPh0rOntKdAtK6fqiGCfQkiu9LrpwGi3ZEJD8ZSXW7udLCrHvefSHw6
	UaPW6U0MMjUGsNsxlILA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAxY-00000008c3T-3NCw;
	Mon, 14 Dec 2026 18:39:40 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAxM-00000008bfn-0QWJ;
	Mon, 14 Dec 2026 18:39:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D2A3344ED6;
	Mon, 14 Dec 2026 18:39:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A20DE1F00936;
	Mon, 14 Dec 2026 18:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273567;
	bh=0hdxFK586xvNZbow32L3YGxme9RbYzEBIE+FXiLTdcA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jFRnPv/dCvYdgKlWRpcyv1H0bl5OFWkcDlcMwne4bYpt8B0e1w5Tv9XpKOOqTGBt+
	 JvFKns3qMjjbjlFUc5KX2i081SAfAydAmwBz0Ehxxcex2k/IDNeQOhx0FvdLkflio5
	 zHVig9NL7YiMT4b8DQjZJ5QnceE4THK351R63KePqNWyd+uD741qM9xhjo7tlAgPPP
	 T2uYCdBlFHCk8yyHDEw6EsaQfN5hju819o+18kJUo0lUVJJmjSAIVqsHk/vBklykF5
	 OKuTW6cgrp9iCgAuJFo4TKFQpIglRf+kNncgLdugFLG9dKRMzquMNaLOzdB1bmPN6V
	 sh20R7QICr5iQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:20 +0100
Subject: [PATCH RFC 07/10] lockdep: add lockdep_set_nofault()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-lockdep-nofault-v1-7-0c9180dc78a5@kernel.org>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
In-Reply-To: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org
Cc: Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, 
 linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
 x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
 linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 bpf@vger.kernel.org, Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5119; i=brauner@kernel.org;
 h=from:subject:message-id; bh=S800kD6L08/dWcrcO1ZaZD6bsAziHpedhNxTeBlDW0I=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDe0GEumfSBGfkco1BLzkH4VzoJrTXvKiNMo1
 hcNQfnAac+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3tAAKCRCOsFbVPuyx
 LShJD/0bZKs+XaMr5EyWMrBqFjA1H8wE+gjZ4EKE6oLUX69Zr6kSshZh0QOVlKq9LX24UN1kk+V
 VXbGRmxenc5q47DWwS+yjzmIkw+f5gMErnORswrn89DY3IOQz8QRqvb/4Psh8JfG5TcnMB9HkL7
 Wc+yBG+NkF4SptOvPh/U9hfHPC6vwh/ulXAJ6X28bqmCNlSthFoaWIcrdDfNjO6Bo9Km7RTsfbd
 xafIGT7AJnmZcitWd6IUu0IJZeMwDF0o5kT8URD2wEVOvbc8ictygSGDD8qAmUpiEa1/Q7aN3zN
 FHpJ26trGFDRzvJqbmCc4pnnCynKFxJ2qNfHxws/KdlLr47uGHNQF0vwVOwrYpbttO04o2PDEpM
 oRpMilEq5gok7XWs7OS9zsrtlonXWyYDWMIQprSxXnaSJ5jjQn3ac3xtwmdsKQJ937Kd8QXwSP6
 B07mwTcbCINgdsWu85ZXR7BOhjbw3TvWTvVyrP8TbWvzSudvQ8vaQKyi14ws5exIqHNc60cmkW+
 7a4hEWH5wzZWKnxswjOivRH+aDRxbD2jpS7Oz/0vIeQ0YxhQagyRZBFpK5MGzMU5qBLC7cstrXp
 1zbGdIHrSDyeo5mQfjypd2kpsQYURF0BjVsh2aOXfQQvnr9LNHC/J66x7p54mI8VRo56XP8eV6O
 YeJaS06vKxgKFuQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add lockdep_set_wait_type() to change the wait type of a lock before
it is used and lockdep_set_nofault() on top of it. A lock that is
marked with lockdep_set_nofault() is a sleeping lock that doesn't
allow page faults while it is held:

	mutex_init(&foo->lock);
	lockdep_set_nofault(&foo->lock);

Other sleeping locks can still be taken under it. A lock that needs
LD_WAIT_FAULT can't and lockdep reports an invalid wait context.

The lock class copies the wait types when it is registered. So
lockdep_set_wait_type() has to be called before the first lock of the
class is taken, just like lockdep_set_class(). lockdep_set_nofault()
also updates the classes that are registered already so that it
doesn't matter whether a lock of the class was taken or passed to
lock_set_cmp_fn() before.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/lockdep.h  | 33 +++++++++++++++++++++++++++++++++
 kernel/locking/lockdep.c | 32 ++++++++++++++++++++++++++++++++
 2 files changed, 65 insertions(+)

diff --git a/include/linux/lockdep.h b/include/linux/lockdep.h
index a6451ecbbe9a..82efceabf36b 100644
--- a/include/linux/lockdep.h
+++ b/include/linux/lockdep.h
@@ -127,6 +127,7 @@ extern void lockdep_unregister_key(struct lock_class_key *key);
 
 extern void lockdep_init_map_type(struct lockdep_map *lock, const char *name,
 	struct lock_class_key *key, int subclass, u8 inner, u8 outer, u8 lock_type);
+extern void lockdep_set_lock_nofault(struct lockdep_map *lock);
 
 static inline void
 lockdep_init_map_waits(struct lockdep_map *lock, const char *name,
@@ -148,6 +149,12 @@ static inline void lockdep_init_map(struct lockdep_map *lock, const char *name,
 	lockdep_init_map_wait(lock, name, key, subclass, LD_WAIT_INV);
 }
 
+static inline void lockdep_set_lock_wait_type(struct lockdep_map *lock, u8 type)
+{
+	lock->wait_type_inner = type;
+	lock->wait_type_outer = type;
+}
+
 /*
  * Reinitialize a lock key - for cases where there is special locking or
  * special initialization of locks so that the validator gets the scope
@@ -199,6 +206,30 @@ static inline void lockdep_init_map(struct lockdep_map *lock, const char *name,
 #define lockdep_set_notrack_class(lock) \
 	lockdep_set_class_and_name(lock, &__lockdep_no_track__, #lock)
 
+/**
+ * lockdep_set_wait_type: change the wait type of a given lock
+ * @lock: Lock to mark
+ * @type: Wait type the lock needs to be taken and has while it is held
+ *
+ * The lock class copies the wait type when the first lock of the class is
+ * taken. Like lockdep_set_class() this has to happen before that.
+ */
+#define lockdep_set_wait_type(lock, type) \
+	lockdep_set_lock_wait_type(&(lock)->dep_map, type)
+
+/**
+ * lockdep_set_nofault: disallow page faults while a given lock is held
+ * @lock: Lock to mark
+ *
+ * A page fault can sleep for as long as userspace wants it to. Mark sleeping
+ * locks that must not be held for that long. Lockdep will complain when
+ * mmap_lock is taken or might_fault() is called while the lock is held. Other
+ * sleeping locks can still be taken under it. Lock classes that are
+ * registered already are updated too.
+ */
+#define lockdep_set_nofault(lock) \
+	lockdep_set_lock_nofault(&(lock)->dep_map)
+
 /*
  * Compare locking classes
  */
@@ -360,6 +391,8 @@ static inline void lockdep_set_selftest_task(struct task_struct *task)
 
 #define lockdep_set_novalidate_class(lock) do { } while (0)
 #define lockdep_set_notrack_class(lock) do { } while (0)
+#define lockdep_set_wait_type(lock, type) do { } while (0)
+#define lockdep_set_nofault(lock) do { } while (0)
 
 /*
  * We don't define lockdep_match_class() and lockdep_match_key() for !LOCKDEP
diff --git a/kernel/locking/lockdep.c b/kernel/locking/lockdep.c
index c3dc84a7cef2..f86768f33666 100644
--- a/kernel/locking/lockdep.c
+++ b/kernel/locking/lockdep.c
@@ -5040,6 +5040,38 @@ void lockdep_init_map_type(struct lockdep_map *lock, const char *name,
 }
 EXPORT_SYMBOL_GPL(lockdep_init_map_type);
 
+/**
+ * lockdep_set_lock_nofault - disallow page faults while a lock is held
+ * @lock: lock to mark
+ *
+ * A lock class copies the wait types of the first lock that is taken. Update
+ * the classes that are registered already so that it doesn't matter whether
+ * a lock of the class has been used before.
+ */
+void lockdep_set_lock_nofault(struct lockdep_map *lock)
+{
+	unsigned long flags;
+
+	lockdep_set_lock_wait_type(lock, LD_WAIT_SLEEP);
+
+	if (unlikely(!debug_locks))
+		return;
+
+	raw_local_irq_save(flags);
+	lockdep_recursion_inc();
+	for (int i = 0; i < MAX_LOCKDEP_SUBCLASSES; i++) {
+		struct lock_class *class = look_up_lock_class(lock, i);
+
+		if (class) {
+			class->wait_type_inner = LD_WAIT_SLEEP;
+			class->wait_type_outer = LD_WAIT_SLEEP;
+		}
+	}
+	lockdep_recursion_finish();
+	raw_local_irq_restore(flags);
+}
+EXPORT_SYMBOL_GPL(lockdep_set_lock_nofault);
+
 struct lock_class_key __lockdep_no_validate__;
 EXPORT_SYMBOL_GPL(__lockdep_no_validate__);
 

-- 
2.53.0


