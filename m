Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A127F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 06:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W+jY8svS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRlsKV/o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jDZWTi7oDy3VDvOJ6qaXVKT28rs96uiiFql2F3IicU8=; b=W+jY8svSf7++t3
	8vhqr+F9JqJThQ/T9+IitkxihsQiiQIszOFTPCc2Lbi/RaG9N57tz+AMpTw75VrvpiKt2n2HllLxt
	wKyDXO8ekSgibM6QcxwIjkt56BwsLyrxjH0Q0p12yaAoTX1JgTT7PBJFl3DXF4rw59PvUuAC9jsEs
	oJBmW6le4YtfpLxuJcoP+2mJXSaZar/o0T4JGmM/Ue/pkkayawkl/UyHKGog7IeV27lTQmKpxVLng
	IIzwVXxdHvnYuc5OHtcykQDT0Fm1xFglzVbvgPtVnTeoT05ByfVvhTvPGum69zNoSr5tVipwilJ2L
	H99VNgC6/3hTa206mvqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjKj-000000023sq-1ORt;
	Sat, 05 Dec 2026 06:33:21 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjKg-000000023s4-0PYz
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 06:33:19 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-387486ad5abso2648438eec.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 22:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452397; x=1797057197; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jDZWTi7oDy3VDvOJ6qaXVKT28rs96uiiFql2F3IicU8=;
        b=FRlsKV/oGu7loHlWFcguqEoUrvXY4CCjZ2dlGO5zDUV9wiOTGXTKBgwpkxuvwXoUjv
         qNzjzkQAYpUiawFIIPvv7ASVgMdrrMW8nesYCTv37KjIT9SfI0i5Dd7pCSs/5SdeVpex
         VIRO6Ix4J++05uOJ48nh3ngJtsM8Lgo88GU9XmGrJZBVuGZ+qrT5IRhyNQMwgIya1vWB
         kN9qXzmxpv0XYMydTIv8AMGwrJmJ9yizavlau1CIovhfQwl3Uoh2KXaaVcIDHD5qUM83
         fSzDR1WHAAuatinyryE55IXY1x1XpVf4v2o2rwLZ9VEVfj3Qyp9QdZmfMssUQ7/cZudp
         AHjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452397; x=1797057197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jDZWTi7oDy3VDvOJ6qaXVKT28rs96uiiFql2F3IicU8=;
        b=lugcQVIdKocXozerJVWDHuN+KobNLcwtgX+otBJOSrz8Qt8P+NPBcxEustKCQ8Ue4s
         6zMLFbA8kFRVN9VUkX6/kMasscr00vdW0GOR5zSwCcBX/UK7cPioRdhyXPNNotFut5p9
         fAmFDD1wek3jRqR/F0Iwz2MsHDGZ6wq0gKmg7YZGkvvp6f0tuluQv04s7DWm2yBjmJ3u
         NOxYGPYlLVGnTkPcLig5oSBOrPVlqd6EZ/RaKXGVI9z6ccdFHTr+gaYtctLnKQvAwu3q
         2wJ3dTUr8TZFDPZkpQVS2QW0I2XyoMiX4PtLjrth/umywzoJxXToEINkB0U6fai15iaP
         PfIQ==
X-Forwarded-Encrypted: i=1; AL+hErGXDi4W07EUNYlgI8EI1sAUMojAJgQCU6Oo/OazXljO0kP7IQYasm5rqpdl5+pW8QstiohhSrBdkwQpwtR+6Wab@lists.infradead.org
X-Gm-Message-State: AB4q+uEa5wKfcdnCeL8irfLi6aKrLPVHI4n8YmMGq+sVPTu2fzXWTD7H
	vwd4e/rkNDC9ujkNK5B+CkPTkhgtN1ttmAQRRwaHuGJkFmPlaSIJ1I2s
X-Gm-Gg: AZFdTZdoi/iRAYUXdH85fBrZTwGhK8xvCVLQfZ9RZSB5XqoHfQCSlqrtvXE8PeMXmZh
	RpLtLARLJxnZaFvZKCyvuEIER78MWeLYUiPIwpmHR++UKrVvl6CuvVcuRMIwm+BtK6p1F1t6Os1
	+2UxpM3TqxMlXmTdS7INAYWRqnA+gszno8F/5xS+HclBGdZdwXAQpVZ33EBw/47/HNaYjbfMQnu
	7hEriHW/66L5NrgxPD2vzSMw7QZ4N7xKiJDS5Mugfr/9Bwc/RhrkDzPRdiQwuCc/ALeBXIuhamL
	hBCzueKTEpzuokdCMDBZA2Wbq24F3n88a+JBrBX6jmDZQmMShyUYYgOEMwDijbHhLPMAxeJb6dY
	9xVh4PC9qL/6qKtdRleGvMmsb4zFgVXPk257kLsUTIxeJlotPoSNCBnQWFg150kM/6N//zUj7jW
	9LNY9XqyTAp4QxV2f6R9zhbFGWmWSgxq9OzrOJLHPOB/onq1/tRIu7xe15tt8ehoSBw6YzpMRdr
	7X6yLG4OcX3Gg2zMfrdK1t2MybKvBLOLgfugVozHc09CQ3I8NwMWJW/2MLWuggn8aILcB8t6BPJ
	Y7TEillKls9uHSZ8BsvHgW/aIKg3Dryo2YHZ2/WSg8V6uV1BPmKfnlETxOiZm6yvXxe39KMi4jB
	KfsZI0u201bJmSA==
X-Received: by 2002:a05:7300:ce03:b0:386:9ba8:2864 with SMTP id 5a478bee46e88-38751e57decmr3898714eec.0.1796452397072;
        Fri, 04 Dec 2026 22:33:17 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm14612341eec.15.2026.12.04.22.33.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:33:16 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/9] scsi: arm: Fix eh_abort race against the interrupt handler
Date: Fri,  4 Dec 2026 22:32:25 -0800
Message-Id: <20261205063229.2518424-6-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261205063229.2518424-1-praneethb2002@gmail.com>
References: <20261205063229.2518424-1-praneethb2002@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_223318_497618_BB2735FE 
X-CRM114-Status: GOOD (  18.81  )
X-Spam-Score: -1.8 (-)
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

fas216_eh_abort() calls fas216_find_command() with no lock held and
interrupts enabled. fas216_find_command() checks whether the command is
disconnectable and clears info->SCpnt in separate steps. If the device
interrupt fires in between, fas216_reselected_intr() restores the
disconnectable command and puts the bus into PHASE_MSGIN. The abort then
stores NULL into info->SCpnt while the target is reconnected. The next
target-driven interrupt ends in fas216_done() with no current command,
which panics the kernel.

fas216_intr() itself takes no lock. These boards are single processor, so
taking host_lock with irqs disabled serializes the abort against the
interrupt handler. This matches what the bus and host reset handlers
already do.

Hold host_lock with irqs disabled around the fas216_find_command() call.
It only removes commands from the driver queues, clears a bit and prints,
so it is safe to call in atomic context. Update the stale comment about
io_request_lock and disabled irqs as well.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3 and
    checked against the source with Claude Opus 5.5. I reviewed the patch
    and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig; arm
    rpc_defconfig, GCC 8.5), clang 23 unless noted. checkpatch.pl is clean.
    Not runtime-tested, and there is no reproducer. I do not have this
    hardware.
    
    These boards are uniprocessor ARM (RiscPC). Compile-tested with
    rpc_defconfig and the Acorn SCSI drivers as modules, using the
    kernel.org GCC 8.5 cross compiler (the platform needs GCC older than
    9.1).

 drivers/scsi/arm/fas216.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/arm/fas216.c b/drivers/scsi/arm/fas216.c
index d0752c0bf425..7626f5102bf4 100644
--- a/drivers/scsi/arm/fas216.c
+++ b/drivers/scsi/arm/fas216.c
@@ -2422,11 +2422,14 @@ static enum res_find fas216_find_command(FAS216_Info *info,
  *
  * Abort this command.
  * Returns: FAILED if unable to abort
- * Notes: io_request_lock is taken, and irqs are disabled
+ * Notes: the host lock is taken with irqs disabled while looking
+ * for the command
  */
 int fas216_eh_abort(struct scsi_cmnd *SCpnt)
 {
 	FAS216_Info *info = (FAS216_Info *)SCpnt->device->host->hostdata;
+	unsigned long flags;
+	enum res_find res;
 	int result = FAILED;
 
 	fas216_checkmagic(info);
@@ -2438,7 +2441,11 @@ int fas216_eh_abort(struct scsi_cmnd *SCpnt)
 	print_debug_list();
 	fas216_dumpstate(info);
 
-	switch (fas216_find_command(info, SCpnt)) {
+	spin_lock_irqsave(&info->host_lock, flags);
+	res = fas216_find_command(info, SCpnt);
+	spin_unlock_irqrestore(&info->host_lock, flags);
+
+	switch (res) {
 	/*
 	 * We found the command, and cleared it out.  Either
 	 * the command is still known to be executing on the
-- 
2.25.1


