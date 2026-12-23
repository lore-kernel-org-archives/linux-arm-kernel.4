Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D5A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 16:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qoC72Nd1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vJc9w5vo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rgH9WeWzTc/gckou0+y7HvkwPxttTI1KFPcHw97C5oc=; b=qoC72Nd1Ocw1+suSJ0Vb7tinF1
	d6IFfJC2Vm440M02xYMQT5H/gd78UAObGP7jws2+7OmJ1HhxzAklEbJQxqrAWTBXfbCMZc04FpIcN
	6FxX3T8j93sW4PzpPDngVXmkpd/ZSELwU1ZQsbswsBQ9GUimSOPWYWlX6vNF5xJnS3N+r8dbkO+3v
	RnAYIMZ18+5hOODDNygO7hEdP66IwhCb4J6vkJEvDc7pyQmVhW454bkeqGJoQjkBqCu4ejPNvPGH5
	iLnQyAD0NTFiptlyem78OiTsMXqgDzm2shMQogG9TBfND1rZqLQuD8D0D35CsZlEDX814/5GliQUf
	uuVhb0CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPFL-0000000DoKX-2oHb;
	Wed, 23 Dec 2026 16:31:23 +0000
Received: from mail-ot1-x336.google.com ([2607:f8b0:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPF6-0000000DoC0-2Vib
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 16:31:13 +0000
Received: by mail-ot1-x336.google.com with SMTP id 46e09a7af769-86611ce2fabso1259648a34.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 08:31:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043467; x=1798648267; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rgH9WeWzTc/gckou0+y7HvkwPxttTI1KFPcHw97C5oc=;
        b=vJc9w5voK5QYV4drHAzJubbR1h6bjEUPV/QbNgN+lwrfWA42TnOwfh23by9OGGaIIp
         j4lcFvo85KSfroGOrKLuxBHVFZQ88Z7L64cDtyJOuGDdsNrZEoqlz0bbOLmatNg2Onbd
         EjPp7dY3dGxuQ9WA/06bZiHFH5Sozr4/l+mbuhT6QdbCUJNA+hIuNubZTmUHXqF1cC8V
         pKe8zyM/yx2bnOkAlqgMiYcyaL0kbGwwBHP4UZ+CDmECETxvIhWEH4ojTkpVgflI60pg
         jY9IY/K7o7RFYlSC0UioF3Fd4SGJT7XSn45tGX25SadhZxbwxvAhVF5ZhCnyUWLoUi3D
         CKJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043467; x=1798648267;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgH9WeWzTc/gckou0+y7HvkwPxttTI1KFPcHw97C5oc=;
        b=RZXPbgvYzmPi5HP1LjUnMMG1z0gqpHx/PZX/boaGRwWBSGuqfbJtILpQvdKK8QgIk8
         s21AvyzdJAsgW9+TFrCHXkZgAFWL9woMruIgC3GTxPR4wFXEnloiQCVj7A3Skt56pygM
         o3vCPHqpWV7uu5BPIFgKKMLJLDz3D0ZSG/mv0FP11/AF2PNMQ3+LFdyvSzeCM6ExnnIP
         UB98Dm9rr2WqVDAZunezRyg06AVByO1+Mt4H9JFe5kDXqDMUQozqrEXzJo9dZM8aWlQj
         n1YNwIW0mYmA9nBo0Em5QffBru3hQ1m0f8wV4993PoNxjjgaZ68JjrZgfT2Tl656okR7
         J4Sg==
X-Forwarded-Encrypted: i=1; AL+hErEF88NorQOXzYhvqlnLs33txZm9W6LBjKYHydJstatMJWjJRLKy6RiTLfwBdfQHi8H25mnziRVVRl4HWFvAmNpD@lists.infradead.org
X-Gm-Message-State: AB4q+uGqlU4OqU6MXAZLZ1dSOmu6OBRKgTGRnPL3sZrVjyWY76a9nprP
	i7tp6Rdd+5bhXeb5NH0nB1nHkOehQaKs65gdYBkj/rceX7xD9hYg9PmW
X-Gm-Gg: AZFdTZcdk0MlV1Hox1WPbidg9decHe0hqftzoIJbG71TgYxulhGd+wJsQcQ1OgyyOX/
	MRE91aR5B21JEfTjJ6jSYGes6Rh7HYrlz70DpjKysUbebccF2opySWZg+LlwGWhv2MjJxVdGlYe
	Q3hkEEGUlG61lDI+ujxeOthJmF9ZhwYaTMdzHsLfbSzwb8oFPmFS4iJ8lLE8KZJzoxuriRV9q9J
	5kiZv9X//VDOOIbBsr1EmpKHIogr0cpqfu3k2NwXlt2mUUgZwMgsP6DbCqQuWICgmI3MVEdLjK3
	GCC0BGSfq7TWFSMAXby7YeJc/79Xd/1rH9R/WqdVvqxfLDmfmsZk7Lbc2A8cAKU8hJXkEvhpu0k
	9dqJQTy9WOPLaQA1a1MRpxGCrNdcq6lR2kNnVamvKbRHeqpXY19zmd7G4c2wjmuHOb1in6PVObj
	gX7FflQ165QTCKohczwQesm0l00F02B9KtDKTJh8Qp7zwCfY67XYQ7+pvv+b7F8TT443jZVuFrK
	2nZ29KCwvziT8BpBPPFBEBWwHVJjLWaaffaM9FOlps5PWpzs+tKU3ZIODXJVvXM2JMJUqKEVsrb
	0Va7COW5CJpm5hlrZvx3G6Bp2LRrOQPKgrIJVOcpzF59agWdpGcoYBw/mG5qhOcZJbAiuySIZ5b
	ilSYFDLSuYpXDBvP07GTfmFIWbtjs/i9WoxaYeItCBD7ICt9Mla5irg7452ib
X-Received: by 2002:a05:6820:60c:b0:71c:560e:a6fa with SMTP id 006d021491bc7-73abcd62920mr4926649eaf.1.1798043467355;
        Wed, 23 Dec 2026 08:31:07 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab918sm14546465a34.6.2026.12.23.08.31.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:31:06 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Sean Wang <sean.wang@mediatek.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] Bluetooth: btmtkuart: Don't abort WMT command wait on signals
Date: Wed, 23 Dec 2026 16:31:03 +0000
Message-ID: <20261223163103.3461244-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_083108_645706_1CBC7CED 
X-CRM114-Status: GOOD (  14.51  )
X-Spam-Score: -1.9 (-)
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_hci_wmt_sync() waits for the answer to a WMT command with
TASK_INTERRUPTIBLE. It runs in the task that calls the HCIDEVUP and
HCIDEVDOWN ioctls, so a pending signal ends the wait at once and the
command is abandoned. On shutdown the driver then closes the port
without waiting for the answer to the function-off command.

Wait with TASK_UNINTERRUPTIBLE instead, as btmtk.c has done since
commit 099799fa9b76 ("Bluetooth: btmtk: Fix wait_on_bit_timeout
interruption during shutdown"). HCI_INIT_TIMEOUT still bounds the wait.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with the driver bound to a software serial port that
answers WMT commands after 500 ms: 5 HCIDEVDOWN calls that received a
signal all returned -EINTR without this patch, with the port closed
before the answer arrived. With it all 5 waited for the answer and
returned 0.

Fixes: 7237c4c9ec92 ("Bluetooth: mediatek: Add protocol support for MediaTek serial devices")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/bluetooth/btmtkuart.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant; I reviewed the analysis and the change before sending.

An HCIDEVUP that receives a signal still fails with -EINTR after this
patch, in the next __hci_cmd_sync() of the setup. That is outside this
driver and not changed here.

diff --git a/drivers/bluetooth/btmtkuart.c b/drivers/bluetooth/btmtkuart.c
index 00c43cb6aedc..19e8cb426c26 100644
--- a/drivers/bluetooth/btmtkuart.c
+++ b/drivers/bluetooth/btmtkuart.c
@@ -136,12 +136,7 @@ static int mtk_hci_wmt_sync(struct hci_dev *hdev,
 	 * WMT command.
 	 */
 	err = wait_on_bit_timeout(&bdev->tx_state, BTMTKUART_TX_WAIT_VND_EVT,
-				  TASK_INTERRUPTIBLE, HCI_INIT_TIMEOUT);
-	if (err == -EINTR) {
-		bt_dev_err(hdev, "Execution of wmt command interrupted");
-		clear_bit(BTMTKUART_TX_WAIT_VND_EVT, &bdev->tx_state);
-		goto err_free_wc;
-	}
+				  TASK_UNINTERRUPTIBLE, HCI_INIT_TIMEOUT);
 
 	if (err) {
 		bt_dev_err(hdev, "Execution of wmt command timed out");

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0


