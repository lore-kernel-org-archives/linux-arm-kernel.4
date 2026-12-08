Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5EC606A684
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZvD9x7lC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=1aTYgO1U;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=hHrSrrLA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uBrnT0ORjAXW4buRIEaingYdHXxF7/wKHo0JQ009260=; b=ZvD9x7lC2zMhwC
	2k6hxT7Q8DDnlqeqQK9h8gpuGgAIUsxxtuLm/4tfFCyRUixv6WuINS4U+nJchLR61AkwpJrtXdVSF
	UqVX2Pg9mdu/WPIyZoVFNO+c/QHJW9cRAnl5icLBxL/jHrIJw4NVRp14U69SGKNBm0UBJf495i2qh
	maUgOBD9ULgQ0XNA/1+N+33tBqJe6xsgqiK1g5hHJY2/3vylfBQwOvmesVnvLMQO3ZDT2D8n0GJae
	zXQKmTE+thn9o71TxAYgEfjakL5KW+EcNlJWVlxujApUweupzBXRzOPfWwNEX2okRimhO7zch48lv
	rPYkP6fuCLkodqXgCDNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb087-0000000A0gK-48OD;
	Tue, 08 Dec 2026 18:41:35 +0000
Received: from delivery.antispam.mailspamprotection.com ([185.56.87.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb083-0000000A0fP-1uZi
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:41:33 +0000
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1796755291;
	 b=nvWq/IsU2I0OJ4Cjdkd+CyYGBSArvUgd7GNHmbXwKhKSkT5agJHdGA74p2YfhYCRiELdbt7q82
	  mG1LKbxmmn8iZdGD/MexXGWiPp8HKoP1K53CC9VwwBDirLVQ0n89kOv8RFrku1/YPpIDmTRr+G
	  WliO/XocsVLkSXJZAIMet04Nx4nepxhge3cCxZoT6v96KvRGeKZ9+SDM65gCcieSMd8kVsKhTC
	  4XASVapNbzB2+2uC3tMzmnEuJV3xqiED9/tbXNbKMPqlVufayXNrUoy3F+2Rnu2+kHcPUiybtQ
	  jn2JgTA3ZyjjTGkdZ+ECZ3ZdSvOYAOWk5nAAbg2ifBgEvw==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1796755291;
	bh=ZkZcNWMFsLc8JY/CrRwiZnrHAfIIv80QPo1gAc1NMiA=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=DKdSvfziz4WenCtx3raw9VgD+1gRZ7jFnXxWDxwes9KHtlaT/jEs/WMZxtfgIWBw5OTy48mA/e
	  dYs5iOn9O4jlfcURYGq/HBligC1IDmlA6pX7UA6weTTxZb3CFEZLHqFFvZrMksyM2uP//Er4SX
	  5e5HlYkqELf1nW3TdW9Mc/2eJKbCWfBtffO+fm/rANaK9spiYKFDvEsggLAp6YG8ez9nTGAsKH
	  REYM3FxpbWzm+bSpHNKaDVsUWO7um0x+HFpZ2xHS2Blq3YZG6rdPn3bArS9L5R290JH+f0bwD1
	  5Sz1THsvnz8bMyZXgHAJ1KsILffSkiMo8rpjaxpvNLdaCQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=uBrnT0ORjAXW4buRIEaingYdHXxF7/wKHo0JQ009260=; b=1aTYgO1UzG7LkjQiWLpUpg09D5
	kPAv6nkardtEZksnMvBe7DUIm3e90oyrxKHMrpwPGlY7iBg+DSxsm4zuo9JEmtXvjK+9+O7GpJrcL
	0du3L/yZDpz8ejBWYoNRa9cwdjmjDOJKtwpEb02xJ63VkuEUkWg8j1NGZE9c4JTLLb4E=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xb07v-0000000EdK1-1O2M
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:41:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=uBrnT0ORjAXW4buRIEaingYdHXxF7/wKHo0JQ009260=; b=hHrSrrLAZtRIFx+cu2W4GIP2OT
	ZmgjfIx1NxI2IOm9kV8vjFWrHWHmdgsrBLWdxOSp4CnynYhLU6jGkIEotMWbKvYQXpC2HZKNOTn7E
	orCiSS5JVZgzDiqT5HbJqJ6OjEiEMMkL4DwoBT95KTBVz6rmQ8yoVcp7cAwBMHwYA/s4=;
Received: from [79.28.115.6] (port=60005 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xb07q-000000003zs-2UxQ;
	Tue, 08 Dec 2026 18:41:18 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 0/3] arm64: dts: freescale: Fix i.MX93 FRDM hardware
 descriptions
From: Francesco Valla <francesco@valla.it>
To: Freimut Diener <f.diener@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Francesco Valla <francesco@valla.it>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Marco Felsch <m.felsch@pengutronix.de>
In-Reply-To: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
References: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
Date: Tue, 08 Dec 2026 19:41:04 +0100
Message-Id: <179675526494.223001.15027484832102166471.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=588; i=francesco@valla.it;
 h=from:subject:message-id; bh=ZkZcNWMFsLc8JY/CrRwiZnrHAfIIv80QPo1gAc1NMiA=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkS/p4WDx/8WR5mrxjFEX1ZiZd7bdDb8vNMq/tSDrg1+
 K9+xXWmo5SFQYyLQVZMkSVk3Y17e+aaf0vbwPgIZg4rE8gQBi5OAZiIfAPDPzU/Db3FT+e/1dh1
 pneC684byT9rdn5yXFy4LTrC1zVP4x8jwx6hv3/PHNp7TuPvgaW2j/oO67dwZ/WxCG3zcXVNdeL
 5yggA
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: 7f9b3a54e7a8cf28473a4c6055c73b7d
X-AntiAbuse: ID - 7f9b3a54e7a8cf28473a4c6055c73b7d
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xb07v-0000000EdK1-1O2M-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_104131_731930_862823E1 
X-CRM114-Status: UNSURE (   4.95  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 14:34:37 +0100, Freimut Diener <f.diener@pengutronix.de> wrote:
> arm64: dts: freescale: Fix i.MX93 FRDM hardware descriptions
> 
> This series fixes and completes several hardware descriptions for the
> NXP FRDM-i.MX93 board and the common i.MX91/i.MX93 device tree.
> 
> The changes enable the PMIC's I2C level shifter, describe the USB2 VBUS
> supply, and restrict USDHC3 probing to SDIO devices.
> 
> [...]

Reviewed-by: Francesco Valla <francesco@valla.it>
Tested-by: Francesco Valla <francesco@valla.it>

-- 
Francesco Valla <francesco@valla.it>

