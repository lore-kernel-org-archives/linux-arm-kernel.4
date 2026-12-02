Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D18606A683
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 22:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NJkFQweG;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=ew8Oikx2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Fsud2Lfv9JtpSZrJB1riSCrWC0Z2cCSZyyj2BZeFMZ4=; b=NJkFQweGrCJ04z
	XIVDEoaImVY2HbVIntFmDgtb/zXvzWPkmqaGDrR+Wop/fryJPlyq3YvmB+3o0HtIlba8vf7sfUPqI
	7+EgZGXf7e2TkQFKsiNdOik02POf1YgYkZQvfftnZQJoYzY6BQVDkecXwCDUaBHoPA7uK084xvy7Q
	XyIcoAyJFiiTjrf/wH1EvbiVCcRi8Vy6lCGGgmA+aN+dF3IPGqVRnwZRbiR/IsEAQouFd2HBotkLp
	46zuCmQ1uJ1l/xxuthvN98VdOkPRTqAtzYcE21/QcSIeBBCPvMExZXCDoHMmoCn/QUdh8Zt4/Xcwo
	ewNxr9PjIoty+HB+ChWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtIR-0000000Cy1P-3cKJ;
	Wed, 02 Dec 2026 22:59:31 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtIM-0000000Cxxj-3me3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 22:59:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=Fsud2Lfv9JtpSZrJB1riSCrWC0Z2cCSZyyj2BZeFMZ4=; t=1796252366; x=1797461966; 
	b=ew8Oikx2y2aElKmbPO5EUk1UU5nLmPGt+UmnOBuKuNMXss/ufo2O0XbWcMVDpillevLROT3SUM2
	G7IJeSqGyGjH9VVWpvZRBWwe0zOGI7TXvJ+pn29ESUM1RoQ31yl8NSqNiIGgmo15njy0xgHUfOs9B
	lDoxDz9WPCyllrbolTgbD0/OinN6oTEqrEemU35hmz8WEBDUPPcAWI9bZrS8PHrTj4pjT81ISPouS
	jNg6xAun3w3n9/5rYCIF6aVhnwoC1J8/YL5h5uMDv5rFHoOhQCObKKwZYKYlzZjAmWExznvOvLKNL
	iWk88L9SDSQBt9mOhI60Chb3EdCR/yLskJuA==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 02 Dec 2026 23:57:39 +0100
Subject: [PATCH v2 4/4] arm: mach-imx: enable shared gpios
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-bl-aw99703-upstr-v2-4-cc41570c0404@kemnade.info>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
In-Reply-To: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>, 
 Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=576; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=SZDDq+kT9+NwzxJD5Yfr3A1GtjR6B3ouiNUf4z6+W1o=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrEKKJg4kkIWG+zD2OnDSDrZFUVOLnasdHaZxRU
 OOG+dOrudGJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxCiiQAKCRCEYUX6QCjc
 8bKtD/4gDEuIuK4D9zldCzEJxtE/M4hFMPiLPAo80I5f4PVStycvHWx8xWY6mL6umTSkJ20IrH+
 mSkJENilHBu7hOwIh9LxL+ARBu8g85mfV3flz3dAs/eYXlazf869WVhIKBlqxmpc3xp6mdRgQlM
 QA8QNXic138DBFLxN23HZcHMqd+OAmRp9Zx+EAZevnwDxCon4aW7iqH0IKAhPEQCjqJkhczoLts
 aKrsCdq9BlbK0ZcAH5DSzAE3aK5gmKczCI3bU5N91K2TDmM7yvmYOYEfGvd2/QtScle+V8BI2If
 Nu4PRfYhhnNR6YeCFvrHHugE/n2wiHJBVQkNye493iEFxjkPI+9XTl4kFYLxvsWKrHQ38zkt+wt
 DsyXgf5CvmE7Of+Nj/5FsNMODpuQmXgTC6+6B59KGQ7XB+21VkanNl358lXGrHI71jzHol7Tq+9
 egXpmJzapEmk9VZKBbe+AW2/ONRMkNju9K5G0f6x1nYjIiNmo4KQaVaDnHsyO4/1xgGj2ZmrB7G
 /+BWeGWZmt8FFHiNxFtNsVk1KWFuUpj6yuiJ6EK07/lUEY0ZULjVScHiwtybnLHgtuwLctZSYCK
 IWfvsgidthVqXiOnDlfoBd5OBY/T/ZbK8xKFKivMSKGzMDe9TlUTYhYLNnqDE2nKxEApgAcLtSM
 xMS3GzRgpgJ4zcA==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_145926_947333_62A3C574 
X-CRM114-Status: UNSURE (   7.27  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backlights of Kobo Clara 2e use a shared enable.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 arch/arm/mach-imx/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mach-imx/Kconfig b/arch/arm/mach-imx/Kconfig
index 3f0521c652cb0..67b1e9e4dd743 100644
--- a/arch/arm/mach-imx/Kconfig
+++ b/arch/arm/mach-imx/Kconfig
@@ -10,6 +10,7 @@ menuconfig ARCH_MXC
 	select PM_OPP if PM
 	select SOC_BUS
 	select SRAM
+        select HAVE_SHARED_GPIOS
 	help
 	  Support for Freescale MXC/iMX-based family of processors
 

-- 
2.47.3


