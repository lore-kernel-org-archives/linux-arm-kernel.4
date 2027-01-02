Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E226606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 12:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hMCdFC/0;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=P7BHSceX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xIZdYMXG1Df2eTUBA0+wKkbXWuccbkiMesBncoBj6aU=; b=hMCdFC/05+9vlcpCeRoadktjql
	8Uu+mU2R34vi5edswK3P6XEsxNCUL65ApV94hx4iPmCk6qaemvZpQMYq7wkcaHXpketSN6LKyASTi
	5yn9klOgcLgE70UBGYPpvGido7U6sorHRigfQ8o06Q9p+6iB9yOPOrC6K3s71B2hq+p8Rso0IvO+n
	iz/hvTzbn6BcZqe+op/B9RtJBB9YUqo1sy+0fyyGwi/dFlB04zCKVeYW/DbwPFKLJQlIveibu1ULM
	uyWB1/cKnkADeR/4M4LtSZ/LxEr3tKUbXjcSyzli6iVgjDTXig0rq8ZJXtLxUIL5crS987oDQbIQF
	RzOxLOEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjyeD-00000002XbA-0jx5;
	Sat, 02 Jan 2027 12:55:49 +0000
Received: from m16.mail.163.com ([117.135.210.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjye8-00000002Xao-2k6w
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 12:55:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=xI
	ZdYMXG1Df2eTUBA0+wKkbXWuccbkiMesBncoBj6aU=; b=P7BHSceXOAp9YCbYGg
	wzPv3wE2rjoy9x+cnA2EBviI7VXPUOvYwDfUaDAZMRdQwhjWXoB+35tPxT+6HLFg
	W9A7Ekr5Q5nAYuXuVFMiQQjU0rACdWr0QWswhADXTUDz2oK2NTQc9VO5rh3fWKbB
	tVZctwSQJtDy8qWsRWDFlrlxw=
Received: from rog (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgAXQTWi8zhrhmhHPg--.6204S2;
	Sat, 02 Jan 2027 20:54:59 +0800 (CST)
From: Wenpeng He <zeknes@163.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>
Cc: Andrey Konovalov <andreyknvl@gmail.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Alexander Potapenko <glider@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kasan-dev@googlegroups.com,
	linux-kernel@vger.kernel.org,
	syzbot+461576769f21a04b4bc0@syzkaller.appspotmail.com
Subject: [PATCH] PM: hibernate: reset KASAN tags when copying snapshot pages
Date: Sat,  2 Jan 2027 20:54:51 +0800
Message-ID: <20270102125451.2187134-1-zeknes@163.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PigvCgAXQTWi8zhrhmhHPg--.6204S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw1xtr1UCFW8JFW8Jry5Jwb_yoW8tw4rpF
	Z3AFWUGrWYyF18tFs2qF1qkry7Xas5Ga1UJrWay3yru34ayrn0vw1q9ryqvry8urWIyayU
	JF4avrWYvan8JwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j02NtUUUUU=
X-CM-SenderInfo: x2hn0vrv6rljoofrz/xtbC7QMOiWs486ObAwAA3y
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_045545_783976_009A1F35 
X-CRM114-Status: GOOD (  11.98  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under CONFIG_KASAN_HW_TAGS (arm64 MTE), KASAN_SANITIZE_snapshot.o := n
only suppresses compiler instrumentation and does not disable hardware
tag checking. During swsusp_save(), safe_copy_page() passes
page_address(s_page) to do_copy_page(). For slab or sub-page tagged pages,
page_address(s_page) carries the page tag while individual granules in the
page carry per-object or KASAN_TAG_INVALID (0xfe) tags, triggering a
hardware tag check fault ("KASAN: invalid-access Read in swsusp_save").

Similarly, during resume get_buffer() stores page_address(page) in
pbe->orig_address, which architecture resume code writes directly when
restoring pages that overlap live kernel memory.

Reset the KASAN pointer tags with kasan_reset_tag() in do_copy_page() and
when populating pbe->orig_address so raw hibernation page copies bypass
per-object tag checks.

Fixes: 94ab5b61ee16 ("kasan, arm64: enable CONFIG_KASAN_HW_TAGS")
Reported-by: syzbot+461576769f21a04b4bc0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=461576769f21a04b4bc0
Signed-off-by: Wenpeng He <zeknes@163.com>
---
 kernel/power/snapshot.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index 69e526319f2..c47a023bb6d 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -31,6 +31,7 @@
 #include <linux/compiler.h>
 #include <linux/ktime.h>
 #include <linux/set_memory.h>
+#include <linux/kasan.h>
 #include <linux/kfence.h>
 
 #include <linux/uaccess.h>
@@ -1420,6 +1421,8 @@ static inline bool do_copy_page(long *dst, long *src)
 	long z = 0;
 	int n;
 
+	dst = kasan_reset_tag(dst);
+	src = kasan_reset_tag(src);
 	for (n = PAGE_SIZE / sizeof(long); n; n--) {
 		z |= *src;
 		*dst++ = *src++;
@@ -2769,7 +2772,7 @@ static void *get_buffer(struct memory_bitmap *bm, struct chain_allocator *ca)
 	pbe = chain_alloc(ca, sizeof(struct pbe));
 	if (!pbe)
 		return ERR_PTR(-ENOMEM);
-	pbe->orig_address = page_address(page);
+	pbe->orig_address = kasan_reset_tag(page_address(page));
 	pbe->address = __get_safe_page(ca->gfp_mask);
 	if (!pbe->address)
 		return ERR_PTR(-ENOMEM);
-- 
2.98.0


