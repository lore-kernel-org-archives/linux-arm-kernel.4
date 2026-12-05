Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD1D60A5BCD
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 06:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y4GguRmC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d4jCMf9v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0zETCN+/cXF7KvXqMDeI/wMgwnCW5xb+k+ggk9TGe/E=; b=Y4GguRmCEg0+5nA2wgQ2Xguo83
	bv5wYxzr/3GqBy5GXYdVaUHGwktzzmppBlZOg8tE6nL/UnYKCgvjpiub3jilMXLj7TsbrQlNYsJCq
	X2TcX+59183ngHJZlOa8lDrL6GGlLxc2MudlZmNeRZ2Zzv6Gg+/HcTYSzt6vwIW5tJw79tPlA4XVu
	xlGvYKxZHFYab/KzKSRO8950vwi2974u4NlCGPfe133Bvz63AzKTIthHjEvZude+UuQnBv7s142OJ
	n01hnSc4Tg/mgIwh4rpvKq0XOEHOBVF2MM0oPlB1DhNcVKXrLMQruxJpww9fMB2gacc+9qfHnKJ7u
	Ps9P/Cew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjKe-000000023rf-0sMw;
	Sat, 05 Dec 2026 06:33:16 +0000
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjKb-000000023rG-4983
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 06:33:15 +0000
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-1b5d60183f9so2080394c88.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 22:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452393; x=1797057193; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0zETCN+/cXF7KvXqMDeI/wMgwnCW5xb+k+ggk9TGe/E=;
        b=d4jCMf9vDCulpbTLrwiBdwBO9lQXKXiFGukws++DxhVJUX8L8JSSHdDsLrNSFVeQac
         URN50fqsaR9AH2B+MjB9k7HRz0s50IK2KXwM/+R46C1ffowmFztTM2OTdZkl732fMS8u
         pXqNhUQP/1rzajOXvRMvHhQ//lpN9KtQOhIZONGEz8tXkRd3+JyHDBGEhxqklXE4jKLE
         wMvgHc6BQGnG/hmuLt+MMquliTeWnfL93z6qMKtX3n7jcU1wFQd2nihYrGWoispCVWRu
         fqIhvcYl+M3XjOUzjy0d0b9AN4gUnoEmiQZHlNPsL6fEUn3x8sRUUCEhmF7NSYUj0sn7
         SYVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452393; x=1797057193;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0zETCN+/cXF7KvXqMDeI/wMgwnCW5xb+k+ggk9TGe/E=;
        b=Xay1cQpfBhTx/BFnooxA3cJjXvD4R9OfQYLMDcnqx1/v5orkzBEyVrSgWJpNO6eQfY
         QfpKB/ErJZvTSkRraaEs0PuK7gWKOWGl583RzRo4R8D7L0WWySJp2BnIoJshsHvpv6Nt
         ny4e7cKAmHPNl9QwvCIH/3P9xrdbFesI7WFZSBS9K76I2VHTxKxJu/EuhYK8PoihAbwA
         RykGyK9ummWk7MjY3/kW6fc5rKWhDXHEB/2R/7ecgbgHzOhZ75O/drQHd6ErFybXp/qC
         Qfd3qKGbDjqkiaj4pgZNRoBpIH7UnsWJfK+6e6cpA1klEsppA6oTS5G+hQH1U3D62nVN
         jrcg==
X-Forwarded-Encrypted: i=1; AL+hErFSdxRHVL0HzhwCW+fTQZhCsmH2I2ImAZrRcvF45Vh+IdpLMHuex/sP/66qLB1qUQgC5wwEpDoRk/y+kzYYmWRb@lists.infradead.org
X-Gm-Message-State: AB4q+uGoV51SeyKJ75pSbPzLopbdb+xZGB2MxbIb3oliHuvtrnikVri3
	fHU1PxInLzuylBmeDvPHT6+X4mRa/CXh4cLE9qFt12DL5UxboT0yyUPY
X-Gm-Gg: AZFdTZdqF3cDnL+9+W8s8ctuf2blEoluN+Jw/1dJoPV39Tx1doQlZpMmz3mW0NLr6bj
	/cHPBGaWYPjfSztd6pEbmix8kBkV7yeqSQc9gsILeiiIHrGTrZxFqmzzOx60kNWLC/OS+rExdfw
	z0Z6EIh83NvlJ8AoKj6IZbPyD5o0I7LBkSPRkTEY44TOQbWVHdCRtOIdWz1N24wvvfuYN7jFPpp
	qgnAN8ZhAmmULJfIJCQjh2ST1Os/eT87AfILuHs1HBbY1fnwsjRYEnHteDb4uBKXBAvhQYO/28Y
	ou+hFy+L51wFxC2eRV8qYOAgpApSciHx4UPAV6OEyOQDabygCA/PnZQl2cfwRVGs7MBQuMtZ+dM
	VzM7HKq1+0iX+JdiVTt6vXmeMaiTIUCDR02KP8RO5A0YyjzVAxaoMgBtvyj+5rKDu9wGhVySiVh
	nk0Tu9UrdZcjr3PHDWTjXR2kSEqDbEes18ETqAORF+setmnOkj+hh2Q7o9i/CpyuZ6ClQ3CdDm1
	ZpwQRcI8gr6vOjiEyYssi8dlLF2zIhZwQrB1n2FWEM0/TlfvM/BnK/2go4HC/XEiKwMt4j9+LjG
	j9D5qnbxhG4lfYKfu9pbshFfjeKolEWQilXslWXaMC8RiWVmZL0mfVhuYKrzCooX1kU=
X-Received: by 2002:a05:7300:ed85:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-387520b0abbmr5398598eec.7.1796452393097;
        Fri, 04 Dec 2026 22:33:13 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm14612341eec.15.2026.12.04.22.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:33:12 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Nilesh Javali <njavali@marvell.com>,
	Manish Rangankar <mrangankar@marvell.com>,
	GR-ETH-Storage-Upstream@marvell.com,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	Brian King <brking@us.ibm.com>,
	Russell King <linux@armlinux.org.uk>,
	Satish Kharat <satishkh@cisco.com>,
	Sesidhar Baddela <sebaddel@cisco.com>,
	Karan Tilak Kumar <kartilak@cisco.com>,
	GR-QLogic-Storage-Upstream@marvell.com
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	target-devel@vger.kernel.org
Subject: [PATCH 0/9] scsi: fix missing locking and dump length checks in several drivers
Date: Fri,  4 Dec 2026 22:32:20 -0800
Message-Id: <20261205063229.2518424-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_223314_030308_AFF7C7CE 
X-CRM114-Status: GOOD (  11.09  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These 9 patches fix bugs that an LLM-based audit found. The audit checks
code against the rules stated in kernel comments, such as "the caller
must hold this lock" or "drop the reference when done". Each changelog
explains the rule and the path that breaks it.

The patches are independent of each other, and each one can be applied
on its own. They are against next-20261204 and also apply to mainline
(007722b8211f), except patch 3, which needs linux-next.

None of them was runtime-tested. There is no reproducer, and I do not
have the hardware. Each one builds without new warnings with W=1, and
checkpatch.pl is clean. Details are below the --- of each patch.

Tools: GLM-5.3 drafted the fixes and changelogs. Claude Opus 5.5 checked
each one against the source and rewrote parts where needed. I reviewed
every patch.

Praneeth Balasubramanian (9):
  scsi: bnx2i: Hold the session back_lock around iscsi_itt_to_task()
  scsi: mpt3sas: do not keep an enclosure pointer across a host reset
  scsi: pmcraid: Take host_lock around scsi_report_bus_reset()
  scsi: ipr: Skip dump entries whose length is not a 4 byte multiple
  scsi: arm: Fix eh_abort race against the interrupt handler
  scsi: csiostor: hold hw lock when issuing port stats mailbox command
  scsi: fnic: Hold fnic_lock for the oxid calls in the FIP timer work
  scsi: qla2xxx: Hold qp_lock when completing command in abort timeout
  scsi: target: core: Fix PRgeneration race in REGISTER AND MOVE

 drivers/scsi/arm/fas216.c            | 11 ++++++--
 drivers/scsi/bnx2i/bnx2i_hwi.c       | 11 ++++----
 drivers/scsi/csiostor/csio_lnode.c   |  3 +++
 drivers/scsi/fnic/fip.c              |  7 +++++
 drivers/scsi/ipr.c                   |  3 ++-
 drivers/scsi/mpt3sas/mpt3sas_scsih.c | 38 +++++++++++++++++-----------
 drivers/scsi/pmcraid.c               | 13 +++++++++-
 drivers/scsi/qla2xxx/qla_init.c      |  6 +++--
 drivers/target/target_core_pr.c      |  9 +------
 9 files changed, 66 insertions(+), 35 deletions(-)


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1


