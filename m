Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F060606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 17:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OnV5CrJZ;
	dkim=pass (2048-bit key) header.d=wanadoo.fr header.i=@wanadoo.fr header.a=rsa-sha256 header.s=t20230301 header.b=T4e1Nx38
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SEzdcg1fj0C129rQLTzC5MopgTJ2beDG1OtBSP+oS2s=; b=OnV5CrJZq/Rn7PEeJdjDK9UABQ
	/OAUTCBsMfyXEc8TFHjDog5BkHMGOQyKxCftJIXXTgGn/1UGgJ741lozLPDh2bjy0kXAVmsjwmE/d
	fSoZNmiD+U7caai1bcTarcqiYHxTyCi/C/MbgZfW8MFkJa7mpLjE3LqXxmv/D8s+4fCdlevdRQXX9
	zqSX3URLpR3pHNuNA9weO6uF3zHwlNmoc4TnEZBWWngwK76mypJL1Ska1NzlsFvsQAgyyhy+Su6DT
	OQfxuaRuK40U5JhAy7OXQS+AheYmWyMpgWJIaHC8r8ylkYRLTpS2q/x65Q7ONfnoAuZodaWmXGSub
	Ut5la8Kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcQSs-00000003LWI-1pwP;
	Sat, 12 Dec 2026 17:00:54 +0000
Received: from smtp-67.smtpout.orange.fr ([80.12.242.67] helo=smtp.smtpout.orange.fr)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcQSo-00000003LU6-1Umc
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 17:00:53 +0000
Received: from device-42.home ([IPv6:2a01:cb10:785:b00:9f13:a1ff:dc18:901b])
	by smtp.orange.fr with ESMTPSA
	id cQSgxXFtr2DFtcQSgxwTDO; Sat, 12 Dec 2026 18:00:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wanadoo.fr;
	s=t20230301; t=1797094843;
	bh=SEzdcg1fj0C129rQLTzC5MopgTJ2beDG1OtBSP+oS2s=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=T4e1Nx38nkIm64lP4d7NR4tqkeE1LBSNh10rz0G2rUmDbyNek1TgOwcpYlJLE7swq
	 MhVH4YjPVDGFeFQbmlJ9cU0PEBBwE1JsCpzlrY6dKVDCT0l0oQbmbGSLvjt70RsFSz
	 lV/ijRU7YImKZ6pTps6i1bLJ2tSA2yNRUBZ/VWUaQow4auP6a6gZ4o+as//x7vIkpS
	 pfn4Oo4uDJQLFzNC79hiBaK5SNw13hpIA1sMmNuNSfOxyBbuBeXjcvGwCyOCRgSt1v
	 zmWxYclzvYN3uYpeXhKb6jbZS+qycxB//s/cScsvKvxUPFCqh6rgZAnfylmAHGJEqQ
	 jh01dFQsQ4ADw==
X-ME-Helo: device-42.home
X-ME-Auth: Y2hyaXN0b3BoZS5qYWlsbGV0QHdhbmFkb28uZnI=
X-ME-Date: Sat, 12 Dec 2026 18:00:43 +0100
X-ME-IP: 2a01:cb10:785:b00:9f13:a1ff:dc18:901b
From: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
To: Nishanth Menon <nm@ti.com>,
	Santosh Shilimkar <ssantosh@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	kernel-janitors@vger.kernel.org,
	Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] soc: ti: wkup_m3_ipc: Constify struct wkup_m3_ipc_ops
Date: Sat, 12 Dec 2026 18:00:36 +0100
Message-ID: <2adcf82e84fde6bfebbf6385942a0f81d715a0eb.1797094807.git.christophe.jaillet@wanadoo.fr>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_090050_991384_C1A2D978 
X-CRM114-Status: GOOD (  11.53  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

'struct wkup_m3_ipc_ops' is not modified in this driver.

Constifying this structure moves some data to a read-only section, so
increases overall security, especially when the structure holds some
function pointers.

On a x86_64, with allmodconfig:
Before:
======
   text	   data	    bss	    dec	    hex	filename
  17387	   6208	    128	  23723	   5cab	drivers/soc/ti/wkup_m3_ipc.o

After:
=====
   text	   data	    bss	    dec	    hex	filename
  17483	   6112	    128	  23723	   5cab	drivers/soc/ti/wkup_m3_ipc.o

Signed-off-by: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
---
Compile tested only.
---
 drivers/soc/ti/wkup_m3_ipc.c | 2 +-
 include/linux/wkup_m3_ipc.h  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/ti/wkup_m3_ipc.c b/drivers/soc/ti/wkup_m3_ipc.c
index eb6074a67ba3..d015571f18e1 100644
--- a/drivers/soc/ti/wkup_m3_ipc.c
+++ b/drivers/soc/ti/wkup_m3_ipc.c
@@ -551,7 +551,7 @@ static void wkup_m3_set_rtc_only(struct wkup_m3_ipc *m3_ipc)
 		m3_ipc_state->is_rtc_only = true;
 }
 
-static struct wkup_m3_ipc_ops ipc_ops = {
+static const struct wkup_m3_ipc_ops ipc_ops = {
 	.set_mem_type = wkup_m3_set_mem_type,
 	.set_resume_address = wkup_m3_set_resume_address,
 	.prepare_low_power = wkup_m3_prepare_low_power,
diff --git a/include/linux/wkup_m3_ipc.h b/include/linux/wkup_m3_ipc.h
index 5e1b26f988e2..e079728cf2ef 100644
--- a/include/linux/wkup_m3_ipc.h
+++ b/include/linux/wkup_m3_ipc.h
@@ -37,7 +37,7 @@ struct wkup_m3_ipc {
 	struct mbox_client mbox_client;
 	struct mbox_chan *mbox;
 
-	struct wkup_m3_ipc_ops *ops;
+	const struct wkup_m3_ipc_ops *ops;
 	int is_rtc_only;
 	struct dentry *dbg_path;
 };
-- 
2.56.1


