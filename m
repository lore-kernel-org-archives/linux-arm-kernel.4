Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B25606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 16:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gm48Cdzl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XmWiIMwc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BoUUgWIUU5tows6pKPYUlOWqW+9GCjU5YrBEibgWZxc=; b=gm48Cdzl6OK+s6QiWPVQZZ+Zl/
	m8Z/POxmWeJv5RN/QJyny4japArMn4kfg8KtYgxfpmM+haCedyZfRlP06W5bdUCzeCpO5Atgb0ik9
	5+X48iL/00nMfiPAumqb5cvVxG7eyvwWxuMXn1t7UBXhNGwN1DJy5cCumFT/0wDTIaqWcsPRaS4wf
	2wrFPXzjj9D2A8zasiBnfDG5oWrNYr59hIebd3adgcqxPmKEkc5PZHonoYHKGfpOUMQMeZfLj62Md
	ixl8UBB9I9KFQDTJ+9mKTXBRmEuXR2rd7yvPbrjnep3KANgDSlyHsbkit2M7Hz91sQgcU2Bg9VHdm
	lFDf0ROw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPFB-0000000DoEI-0wyf;
	Wed, 23 Dec 2026 16:31:13 +0000
Received: from mail-oo1-xc31.google.com ([2607:f8b0:4864:20::c31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPF2-0000000Do9y-2QYC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 16:31:05 +0000
Received: by mail-oo1-xc31.google.com with SMTP id 006d021491bc7-702fd86d674so1996297eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 08:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043463; x=1798648263; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BoUUgWIUU5tows6pKPYUlOWqW+9GCjU5YrBEibgWZxc=;
        b=XmWiIMwcBOVazLWRNMkgzbRpqJpBLuC8QE2AyfqZVv+a+uPER1a1mclERhdeH6LYeL
         oSu15xHnjF4MnQC/rqu0OXbhuPgYHlYgSiDqyEzstBZy18PSeu5m7uJn9+oXErmOPhsl
         z5g4SjZlDCBuOcuaQ0uyilz95a/vFUemVK3A8hMakQ1VeFg719UyYL9xIXDKNc1f9h+9
         fc3KOTySZ3R+BjaMuPzvnzEGmWAMXEwzByLJtOcG26UDKhr65zLoAIbepgFtIL7eFiIs
         Fi4ZmWr8cErHIOfr/3IEC27nGgs73kdoCa/aW/9eS1Z4pbnTmXjxru/cFpWNtmRrmeFq
         qGRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043463; x=1798648263;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BoUUgWIUU5tows6pKPYUlOWqW+9GCjU5YrBEibgWZxc=;
        b=B1GxsodwHxrY+0nRd5pTnemckCArUNf5xfKRnjyJN2EpjTFJHhlE3Xl4vJ1Hhai7G/
         mzomQjpsv6ovmJIVG18X6t8FLpqu36bQHjgVWuqu2i0ZnyLhNfomO/JThMSQwI3+soPm
         cxxGwDDSG1mfAkmHDwMOnbae2vyzVnSTAAT5i8tNk4knbS8TaywMFZDf4MujgeuauEeg
         MXW7uECh5nmQSCTpSQh0/sI+0ckQdV/tu/N1d0NqXD3747Yyf24z/dzzS+smbfe8Ex3R
         bruNPizVuHHprWSI3sTCzso/wfEQ6vM4jGJLrT47oZOFzuYwlaHPhOnaAjicDO2ZBUx3
         Dx9A==
X-Forwarded-Encrypted: i=1; AL+hErHEtm3KzdhgpG6duxbGdEQrzkFvrrx45y6Y57uYF2L61VyNhTglZ1TM5o+rniLcIIeLt1nNGCcYCakYcwL6T5oD@lists.infradead.org
X-Gm-Message-State: AB4q+uE7VpaNq6NuukgePuUdrz2NvWq+RPMFgSwWyiq6AqsralK8LL0D
	6PZhdS1XJ5XptZrf/hXt+giaaq8vlVCatgpLirBezbjJlExoZnzH1wQs
X-Gm-Gg: AZFdTZdbNOfi9Yl0uiGPaqj7aCbRWSDjrFR1RJ1MPGOJ7w/Q6Exsj5ueyg0ilkMxzEK
	6nah4jjP9tFvKFo0CwXDgJdrJ8lCt/JxdpOpi6CH050VZS49oOm8HdpBJgKFUEERPfmEbLDNsaF
	r0NMeRsoxW/2Vp4tZwTdJAfsVgxfArsCQa18/m0xP9gpxVBWIPvioC379qBABCKQ+ZMze2OVnTG
	UBpn6U9GXKn3hs2P3tMtnxkIaWZtVM5pE2X+cCvAfdniFQ4cxg+FtmlNn3uPDlgrvJyQ6s9zECm
	Uhhhh3joApdZbvaZSDxbv+ufqFZwr37SPJ6keY82KFBBvt/Q7xz8MdVKBGCwlqxb6m0bHNGZLUV
	lyUUAF4ejfqlPcAVnzBWlpaxenpSreg9GbX5udC7eZgRId/mFlR2H73aAWTnVSsfh/+AWo2vbdn
	t1y5ZKcNl0YNvwM9HF4DVf2qXPAJW1BfNPsQ4HQNCn31PVzYIY9xbrnAFgB/4rbogWcfzWznwrc
	J8smLMD2YPBBlDSo9rwSHqqBQqtF9NEcpIsmTS0Z0ZS+FJKwV1EGWFMg/9GVmmJKGq4X7pO9GJg
	ufnoCtj8xj8NH2e5hgfwFGqG+JpAUf276aQkrgAUK2itrsCw6GR696Au/IaaE6idcSozFoFHGr5
	AfL2EVaAjENkqs9O1e8myVDx4NRX5mqIp5vO9J1w=
X-Received: by 2002:a4a:e90e:0:b0:71b:436b:6f91 with SMTP id 006d021491bc7-73ac4d773b3mr4770461eaf.40.1798043463483;
        Wed, 23 Dec 2026 08:31:03 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm10529218eaf.2.2026.12.23.08.31.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:31:03 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sean Wang <sean.wang@mediatek.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] Bluetooth: btmtksdio: Don't abort WMT command wait on signals
Date: Wed, 23 Dec 2026 16:30:59 +0000
Message-ID: <20261223163059.3461166-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_083104_730618_F34236A0 
X-CRM114-Status: GOOD (  14.39  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_hci_wmt_sync() waits for the answer to a WMT command with
TASK_INTERRUPTIBLE. It runs in the task that calls the HCIDEVUP and
HCIDEVDOWN ioctls, so a pending signal ends the wait at once and the
command is abandoned. On shutdown the driver then closes the device
without waiting for the answer to the function-off command.

Wait with TASK_UNINTERRUPTIBLE instead, as btmtk.c has done since
commit 099799fa9b76 ("Bluetooth: btmtk: Fix wait_on_bit_timeout
interruption during shutdown"). HCI_INIT_TIMEOUT still bounds the wait.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with a test module in place of the SDIO transport that
answers WMT commands after 500 ms: 5 HCIDEVDOWN calls that received a
signal all gave up the function-off command without this patch, and all
waited for its answer with it.

Fixes: 9aebfd4a2200 ("Bluetooth: mediatek: add support for MediaTek MT7663S and MT7668S SDIO devices")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/bluetooth/btmtksdio.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant; I reviewed the analysis and the change before sending.

An HCIDEVUP that receives a signal still fails with -EINTR after this
patch, in the next __hci_cmd_sync() of the setup. That is outside this
driver and not changed here.

diff --git a/drivers/bluetooth/btmtksdio.c b/drivers/bluetooth/btmtksdio.c
index f63a05f6c6c6..e4d73dba7c08 100644
--- a/drivers/bluetooth/btmtksdio.c
+++ b/drivers/bluetooth/btmtksdio.c
@@ -202,12 +202,7 @@ static int mtk_hci_wmt_sync(struct hci_dev *hdev,
 	 * WMT command.
 	 */
 	err = wait_on_bit_timeout(&bdev->tx_state, BTMTKSDIO_TX_WAIT_VND_EVT,
-				  TASK_INTERRUPTIBLE, HCI_INIT_TIMEOUT);
-	if (err == -EINTR) {
-		bt_dev_err(hdev, "Execution of wmt command interrupted");
-		clear_bit(BTMTKSDIO_TX_WAIT_VND_EVT, &bdev->tx_state);
-		goto err_free_wc;
-	}
+				  TASK_UNINTERRUPTIBLE, HCI_INIT_TIMEOUT);
 
 	if (err) {
 		bt_dev_err(hdev, "Execution of wmt command timed out");

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0


