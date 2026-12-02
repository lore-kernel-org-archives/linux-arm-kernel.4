Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D40606A332
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 20:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bkeT/Ljq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/vfLqld
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FN3Bbbst5D0sGRM0932dqc0PNYvsp0yyVthhcry7hX4=; b=bkeT/Ljqkl+s/Q0C2ljAE2B7Vl
	WizZYHx7oft44fSAQcyJxVMrbkd0kkLvObZd6H5I74zZFv+7owUca/PpCVSMb3itWccdD+4tJo2Yt
	VUjj1okj7aIltcRzibu2zTM8+9JMdrH8ku6frI32MncOBHSi4lctKYM8Rtc+o0fMuItwav/ZR/bKM
	320GicHd2Usn/2s04r1sIXRGA++YdlpnLZP7CnVILciSCRUrJSlGkYew2qVxtF+MkFUU7nuNb7zYZ
	RKGkCHm3P5Upw5D49UvEvSy9DGt1bdHz0k9SK/7+pEd5WuScOzCElMpWL3CcAp9IbXE8gcX8j5zcw
	hEqeT+iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqkc-0000000ChRQ-0CSo;
	Wed, 02 Dec 2026 20:16:26 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqkb-0000000ChQq-1LWl;
	Wed, 02 Dec 2026 20:16:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 08CA9458B4;
	Wed,  2 Dec 2026 20:16:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796242584;
	b=F9zRiEBTm10KCgmSH7e9lF35q66roHjtv5qQp0QJxNRNUJNnCPTJ23j5rKiytNPhr4xg
	 hIKQhtHbOLnmC5JLyLpBanWdwcLKALKKa+8CtYWBj40ZTADNstTefsekpzeOoG7AYO5uC
	 GDvVFZxFJlk/uL1jfITts+VdaHs/KTIMEeAAQ4Fb73p4oxQrzrUpd0GAk/96sLiCn2K4T
	 r/0sCZwcRS3Qk2DpvSiWe0UoT2RSEqBs6y3DX3nHQpsEWOFFOuLYH72YAZ134EfZFuGPE
	 ceLJb6aj9FnARuPcAZWaTn13qlXtlFWXZCSMc3yQawKglUlsrxw4MBWCOBBXNxZ6cAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796242584;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FN3Bbbst5D0sGRM0932dqc0PNYvsp0yyVthhcry7hX4=;
	b=JBMSnfzHzPx3Zz8H6c6lNRwzflqD4oY9S139aze8UxYx4jW+9en9zyliOAhrVqZ6iqqV
	 jhVL6Nhyq0fmZtWGZvtAxDAystKbU4hE+j75UvFZS6v1UrvuXEsPZPsmkVWq6fGAc/LlN
	 HluzgZM/uwifwtgIE/4hg0Wn2uLgjOGm9bFuwxFaE2PAqpa2m1yYBy/A3ovMNW1w1Okvj
	 emcmbJ9SXi5vxDmfXjdBN5oIV497oK7EVSQ76AA8NNUm+73VFbN2FX/YE4f2817jKI6nC
	 819hvg1og5oEYr9sanvN3AlO6H7QlzuE70Tm22VCjQ3zSSVB+KpiKTFDJeUkb4nQijQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 776471F008A0;
	Wed,  2 Dec 2026 20:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242584;
	bh=FN3Bbbst5D0sGRM0932dqc0PNYvsp0yyVthhcry7hX4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=V/vfLqldgyKsODXHUbUAhKVq+a7jrwWp0NK9Bk6wawUtAn5mwKobCVQ+KnD091+I6
	 8Nn8udmul29QYpnWOEXtgXkOnItgzHZKUvEQBfu4BE/WJRYSfZ6lbEmL5kJshvtfpt
	 SASdgVK9wkNPE/x70XBcRgQSUnhuWd/j0ys1e2ikQ+f7ZtjQg0OF31V/mMr0VXQvU+
	 qcMLIHYOEV6/CT4Q5onFkqjNZWvePqAMdVyB0seCAno5rsKLjGA6XX3YntGXQVSIp+
	 t5QK0Zg7LNT+2iHLgt3DQEIM+W6i9l5roUJdOB6yuBWLM81oCqtL/Lz0+P3mSzOdaa
	 CnITRsVsmsgZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 066844F64C;
	Wed,  2 Dec 2026 20:16:23 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 02 Dec 2026 20:16:13 +0000
Subject: [PATCH net v10 3/5] net: phy: stop postponing PHY interrupts when
 phy_suspend() fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-b4-phylib-mac-pm-irq-v3-v10-3-2f938d473f17@iav.lv>
References: <20261202-b4-phylib-mac-pm-irq-v3-v10-0-2f938d473f17@iav.lv>
In-Reply-To: <20261202-b4-phylib-mac-pm-irq-v3-v10-0-2f938d473f17@iav.lv>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, linux-pm@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Lukas Wunner <lukas@wunner.de>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, 
 Wei Fang <wei.fang@nxp.com>, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, 
 Paul Barker <paul@pbarker.dev>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Doug Berger <opendmb@gmail.com>, 
 Thangaraj Samynathan <Thangaraj.S@microchip.com>, 
 Shenwei Wang <shenwei.wang@nxp.com>, 
 Haoning Cheng <Haoning.CHENG@cn.bosch.com>, 
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2342; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=uRMMA0Q2puJNX3mPj5NSRgKeAYrUSBenrydqXPVYlvM=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkCNZPPBz/o0NhjGNB6c/3BRQ2NrZyJmyJVOlssgy73/
 l/h0ubbUcrCIMbFICumyDLhkMatjCVX//p7mD+AmcPKBDKEgYtTACYi58DIsE7r+uWd+WaBEZwz
 mfwWss/YeKvBvsEz5utLaw5bwWmmzxgZVkpleThc8355++zJpNbqLLPWqL8bMrw6tqmqLLl2/FE
 1AwA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: iav@iav.lv
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

When phy_suspend() fails in mdio_bus_phy_suspend(), irq_suspended
stays set and the state machine stays stopped: the PM core does not
resume a device whose suspend callback failed, and the next PHY
interrupt disables the line until the next resume.

Undo the postponing and restart the state machine when phy_suspend()
fails. Set suspended_by_mdio_bus only after phy_suspend() succeeds.
Set before it, the flag outlived a failed suspend, and in a later cycle
where mdio_bus_phy_may_suspend() returns false, mdio_bus_phy_resume()
ran phy_init_hw() and phy_resume() on a PHY that the MDIO bus had not
suspended.

The error returns of mdio_bus_phy_resume(), after phy_init_hw() or
phy_resume() failed, stay as they are: the postponing goes on, and a
line that a postponed interrupt disabled stays disabled. Undoing the
postponing there would run the handler, from the next interrupt on, on
a PHY that did not resume.

Fixes: 1758bde2e4aa ("net: phy: Don't trigger state machine while in suspend")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
Haoning Cheng's Tested-by on v5 is not carried: this patch no longer
changes the resume error path.
---
 drivers/net/phy/phy_device.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index f2e2370b4be7..2d2058c29f30 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -368,6 +368,7 @@ static __maybe_unused void mdio_bus_phy_resume_irq(struct phy_device *phydev)
 static __maybe_unused int mdio_bus_phy_suspend(struct device *dev)
 {
 	struct phy_device *phydev = to_phy_device(dev);
+	int ret;
 
 	if (phydev->mac_managed_pm)
 		return 0;
@@ -385,9 +386,20 @@ static __maybe_unused int mdio_bus_phy_suspend(struct device *dev)
 	if (!mdio_bus_phy_may_suspend(phydev))
 		return 0;
 
+	ret = phy_suspend(phydev);
+	if (ret) {
+		/* The PM core skips the resume callback of a device whose
+		 * suspend callback failed.
+		 */
+		mdio_bus_phy_resume_irq(phydev);
+		if (phy_uses_state_machine(phydev))
+			phy_start_machine(phydev);
+		return ret;
+	}
+
 	phydev->suspended_by_mdio_bus = 1;
 
-	return phy_suspend(phydev);
+	return 0;
 }
 
 static __maybe_unused int mdio_bus_phy_resume(struct device *dev)

-- 
2.43.0



