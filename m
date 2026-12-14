Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19020606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uryVu5vZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xrN6hfRe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=AR5/Lp5eCVO6aHYUWkBD3932vxwZEQaa51EkEgQa95o=; b=uryVu5vZz1FdWdGD8dfDJMNSV2
	3/GxH9BCrcp7lMczBrLi5cSq9UDfaGf29xBeJH2hIhF3xiYWexw/AyuEDirg28lVlRQ/P5ZLd4Wby
	JQanr4dGynCW4wTlti1H2/dK2Lqn6alyi2xpsZ86nOtf5Pq9h/jiaESYnGfsujUt3T90UouUkde/9
	9H11UoZRuLjssbvUy7VCHy5e3SWlkdyBoThfpGMg6di7hT5F7K1re9xcbQvYgzLv8aUbjqgGfTF3m
	dkhT/u7yb/NgLF7Xf/Ot//NtaJCNlNThj9sI3jXEckVVS7LxjN5Kspd6UiRBXz/PWuWrxD5YRp89c
	J3ckRlyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9hD-00000008MA8-01jn;
	Mon, 14 Dec 2026 17:18:43 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9hA-00000008M8q-1r9q
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:18:42 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8e62bd929acso1547985b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 09:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268719; x=1797873519; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AR5/Lp5eCVO6aHYUWkBD3932vxwZEQaa51EkEgQa95o=;
        b=xrN6hfReZQqgYVumzOPHUOnxOKo2SGOc/RApGnx5t2HJzWPdSOme/bariXYRNRDgkz
         LYRvTAZdaS6NXjaTHLNnaM1pT8DzdrDuspYqotne0Gqp2KhTOavy5R1UsDjo2arI9toW
         JhLner5xV13N2+BZTbq+3RnNDog3L2ANBF9NZrCGp6Ddo12Rysjw5vcTNmeRqFmWb5AI
         a3xokovb8mR8vo94A7GOmRspz4zf4kkFtgyiozfqJT9ACLyxDlap52EEq71LpNfKeFvy
         TVqth0y0yLGUIwDX8u+QtXZ2HgFw5awWLYY/y+TW50hMmzwxNkd971bM57/pBpJCwBpf
         Af2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268719; x=1797873519;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AR5/Lp5eCVO6aHYUWkBD3932vxwZEQaa51EkEgQa95o=;
        b=oaEtXkCl+qhg+EG9u63pLmpfy6laX8icDMmJvydlW3GHp6UeExuNpDWkJbE55FHAyf
         mrpEyMscnra3nY2ZLqb9NyAsy1b+1CMysp0AGhw3x/d5T2mFMsloutLhaCRQSOrE+/z4
         XAig19lUD61jW8qjayfbObJ4hFdy1l0a4KGqwFjj8mP0FIl4zBQVRunYyQVrNbWTdLxB
         pl+v4iM5IrlsZKJBu7p2J6fUI5odTHmkF1DywwthV6bfRjTksFKAc3XWUkkSoI4u7tXR
         lToJ59vDhdlfEkj0Wv1zbvvEK/wFZyaexrt742arLr1pzBvzhWmqnbrM0G2eodgpOTUV
         N5fQ==
X-Forwarded-Encrypted: i=1; AL+hErHdOdP+4gZJyBnqvJDlyOewOJ3bhpnDWGbbbhyLYJ8ODwEQh+9HGCi88mYMw24sXuAL7uGl4YPrF9Ygip/fCifu@lists.infradead.org
X-Gm-Message-State: AB4q+uGlSYtk8PwnjIxgyJAzNpJIHyct34ybJBYI68L6ls3So+ZZ1h1k
	Tiab74zdl/0oNU7b6gwg3pwmiPea3GlYXI1ztADNK+at3TvcdZKKUG69
X-Gm-Gg: AZFdTZezaeaxFl1wgy9nqHWx2tVcuUDztTxqU3Xt1kVJMTdCN0NfTZYOnG3HEVEH/gP
	vwWRd0CEmFknWg8wMPLfFnmn5BIWTRk53GjMX71MozrYb2vsoPtA9D1IOkdjEFM/o9l7wxmr39h
	c/b2X5RTj9cM4J9BbB4JFqzQAMdqZvfAPBe4bW1+mSA8W3MUlqMQTlD3oPHsK0QCxOghn1qki3u
	uu5M5R5HSI/wVJ9r8l12589qWxlgh1ZVQ77379u7FgEVRmd/dsbpBCbyL1bN0YJzLYsbwSHVsz6
	Su5YxSn02qyALoo8Q+KLOg06oztmDTPDR0XtvEDL8hLc8b5V9Hh29EF/JwWLqnb0zjR90QQ6jxj
	NVMwWo106/xr5HtbWrkOlrKq28uAP0QnYBOhJgz2FttnKH3f8BxqpHFCuQccS4haInMfq/PCRE/
	b14OH7ZsdfAF6VX6naE4ZaQ3Fy+4ZDeuyHLWw8l0i+ArDe5ncsnsVyq8sd5WTo5FzfOls9xcRqU
	Dh1ZHuo7q/wMqZBvQqZ/8V7kFRhN8h1lbZUzzRoEIR3ZAw6eK5RuFaxX7nXXrNeZZHNHV7OrhZV
	ySZSyv6WvMtxKOLe
X-Received: by 2002:a05:6a00:2993:b0:8a0:70ff:ab2c with SMTP id d2e1a72fcca58-8e9eb095543mr4702763b3a.57.1797268719426;
        Mon, 14 Dec 2026 09:18:39 -0800 (PST)
Received: from dell ([185.220.238.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448ad753sm4013877b3a.9.2026.12.14.09.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:18:39 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>
Cc: Dawei Feng <dawei.feng@seu.edu.cn>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-media@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: bcm2835-unicam: Fix refcount underflow and double DMA free
Date: Tue, 15 Dec 2026 01:18:34 +0800
Message-ID: <20261214171834.68328-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_091840_799425_77F943FE 
X-CRM114-Status: GOOD (  14.47  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

unicam_async_complete() does not take a reference on struct unicam_device,
yet its unregister error path calls unicam_put(unicam) after
unicam_unregister_nodes(). Dropping the baseline reference acquired in
unicam_probe() frees unicam prematurely while the async notifier and
platform device remain active, causing immediate use-after-free accesses
in async unbind and unicam_remove():

  BUG: KASAN: slab-use-after-free in __v4l2_async_register_subdev
  Read of size 8
  Call Trace:
   __v4l2_async_register_subdev
   v4l2_async_nf_try_complete

In addition, both unicam_register_node() on video registration failure and
unicam_unregister_nodes() call dma_free_coherent() on
node->dummy_buf_cpu_addr without clearing it to NULL, leading to a second
free when unicam_unregister_nodes() or unicam_remove() runs:

  DMA-API: device driver tries to free DMA memory it has not allocated
  Call Trace:
   check_unmap
   debug_dma_free_coherent
   unicam_unregister_nodes
   unicam_async_complete

Remove the unbalanced unicam_put(unicam) from unicam_async_complete() and
reset node->dummy_buf_cpu_addr to NULL whenever it is freed.

An earlier unmerged patch addressed only the dummy buffer double-free;
this patch retains that fix and also removes the extra unicam_put() on
the unicam_async_complete() error path.

Fixes: 392cd78d495f ("media: bcm2835-unicam: Add support for CCP2/CSI2 camera interface")
Link: https://lore.kernel.org/all/20260515152529.1007540-1-dawei.feng@seu.edu.cn/
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/media/platform/broadcom/bcm2835-unicam.o`
  (0 warnings). Reproduced the DMA-API double free and KASAN UAF in
  QEMU/KASAN using a DT overlay and kprobe failure on unicam-embedded,
  and verified 10/10 iterations pass cleanly with this fix.
 drivers/media/platform/broadcom/bcm2835-unicam.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/broadcom/bcm2835-unicam.c b/drivers/media/platform/broadcom/bcm2835-unicam.c
index e7c708cdd7f..2832fce0ff5 100644
--- a/drivers/media/platform/broadcom/bcm2835-unicam.c
+++ b/drivers/media/platform/broadcom/bcm2835-unicam.c
@@ -2362,6 +2362,7 @@ static int unicam_register_node(struct unicam_device *unicam,
 	dma_free_coherent(unicam->dev, node->dummy_buf.size,
 			  node->dummy_buf_cpu_addr,
 			  node->dummy_buf.dma_addr);
+	node->dummy_buf_cpu_addr = NULL;
 err_entity_cleanup:
 	media_entity_cleanup(&vdev->entity);
 err_unicam_put:
@@ -2381,10 +2382,12 @@ static void unicam_unregister_nodes(struct unicam_device *unicam)
 			node->registered = false;
 		}
 
-		if (node->dummy_buf_cpu_addr)
+		if (node->dummy_buf_cpu_addr) {
 			dma_free_coherent(unicam->dev, node->dummy_buf.size,
 					  node->dummy_buf_cpu_addr,
 					  node->dummy_buf.dma_addr);
+			node->dummy_buf_cpu_addr = NULL;
+		}
 	}
 }
 
@@ -2510,7 +2513,6 @@ static int unicam_async_complete(struct v4l2_async_notifier *notifier)
 
 unregister:
 	unicam_unregister_nodes(unicam);
-	unicam_put(unicam);
 
 	return ret;
 }
-- 
2.53.0


