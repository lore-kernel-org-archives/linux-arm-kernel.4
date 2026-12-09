Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245AB606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GgfyyLw/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqSgzAwc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Z0zCHik5zLaP1dVS2w6e5PsdMs0yRyw1d67u1fYFgCM=; b=GgfyyLw/36SlHJ
	D421pYV8Pgr4LLKttVdDtPt2E2aZIk850q5vnXqjaB7FHYClPY26PocuPm6Tn058i7HvWedEv9xbj
	EZ14p3IPf5TBYcNsiu/IC2XReXyZv/0EZOhMnyFyoZV54F8HjpCvhFryW1On5v8ELTMI7qkb+7yXE
	YfKaTS3nHt17XMc/iiiHO/ckc0WpJfvDTOJ74ksw82i1JyjOPKrwLzvE/rkiAp2m7cKVyQOFWbEf7
	N6lWc/khvSQ/9uXYlCv5vVbvpID0wlN5Mcw2hglHDRryZmhRAx5/4+zI81DOXfalv/0vOxkCw0lUd
	KG9eVv2DRpvmQwBjNunQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEcO-0000000BVz3-3iWf;
	Wed, 09 Dec 2026 10:09:48 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEcE-0000000BVue-29tL
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 10:09:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C15E662162;
	Wed,  9 Dec 2026 10:09:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A00E91F00936;
	Wed,  9 Dec 2026 10:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810977;
	bh=Z0zCHik5zLaP1dVS2w6e5PsdMs0yRyw1d67u1fYFgCM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=WqSgzAwcJtgxFtwVUNL8IsJnjxhzeq5hOKpqQQAU5YtP7LT9jkpAMIUFx+ONEmy1d
	 8dZAwTQixPJDf99AKqfu/+XYL9Ar6JKakmju/6eXMeUGYmzwxlOI9O43umNDoRCPYV
	 e5CKpjLtwLMhvtGVR7GMVlhuaBoP1Sfp7Q36UxUJcSG5ppLfT3xa8zyNdV8nj36hlU
	 GIPJCoGlNFyiwL6s9JDBUgrAifqOukMT3yLUqqn76h8wnadR+DCY9ojBsYyDRZhx1G
	 gBzzjpNCUPm/5p9dT7+zGAfBCj13wtuVDCCqIcmYFLBHIvVbmSU6tAtP/XXQ3NyVSt
	 dOr8BY+z+dvzA==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Aneesh V <aneesh@ti.com>, 
 Benoit Cousson <b-cousson@ti.com>, Boris Brezillon <bbrezillon@kernel.org>, 
 Christophe Kerello <christophe.kerello@foss.st.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Grant Likely <grant.likely@secretlab.ca>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jean-Jacques Hiblot <jjhiblot@traphandler.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Joseph Lo <josephl@nvidia.com>, 
 linux-arm-kernel@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-tegra@vger.kernel.org, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Santosh Shilimkar <ssantosh@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>
In-Reply-To: <cover.1796203994.git.lee@kernel.org>
References: <cover.1796203994.git.lee@kernel.org>
Subject: Re: [PATCH 0/8] memory: Fix Critical and High issues reported by
 Sashiko
Message-Id: <179681097284.84286.5119020817249720926.b4-ty@b4>
Date: Wed, 09 Dec 2026 11:09:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 02 Dec 2026 09:33:47 +0000, Lee Jones wrote:
> memory: Fix Critical and High issues reported by Sashiko
> 
> These issues were reported by Sashiko.
> 
> This series addresses all open Critical and High severity reports in
> the memory controller subsystem, rebased onto mem-ctrl/for-next.  It
> fixes a devm lifetime use-after-free in of_update_property(), timer
> teardown and re-arm races during suspend/resume, child depopulation
> ordering, REQ2ACK bitfield and divide-by-zero bugs, AMCR bitfield
> shifting/masking, __fls(0) undefined behaviour, and stale invalid
> custom_configs pointers.
> 
> [...]

Applied, thanks!

[1/8] memory: atmel-ebi: Use non-devm allocations for of_update_property()
      https://git.kernel.org/krzk/linux-mem-ctrl/c/4ac6fc45a6295ef639fb4271f13b6b6418c156f4
[2/8] memory: tegra210-emc: Stop timers on suspend and prevent training re-arm
      https://git.kernel.org/krzk/linux-mem-ctrl/c/f9b16112e9b1eba14f7572c61a4035c2a67fda77
[3/8] memory: stm32_omm: Depopulate child devices before disabling clocks
      https://git.kernel.org/krzk/linux-mem-ctrl/c/830695c2f589b6bd56a32ae32c4dae3145099d7f
[4/8] memory: stm32_omm: Fix double FIELD_PREP() and clamp for REQ2ACK
      https://git.kernel.org/krzk/linux-mem-ctrl/c/6ce17de330cb9de9818ef0922c45b1c176f71596
[5/8] memory: stm32_omm: Avoid division by zero in req2ack calculation
      https://git.kernel.org/krzk/linux-mem-ctrl/c/36d97e4777f672d9882f6b09141e6f301b23b490
[6/8] memory: stm32_omm: Shift and mask AMCR value in stm32_omm_set_amcr()
      https://git.kernel.org/krzk/linux-mem-ctrl/c/5f0dfd303c9f0c5d6e6efcf9681272f6e063c15c
[7/8] memory: emif: Avoid __fls(0) and underflow in of_get_ddr_info()
      https://git.kernel.org/krzk/linux-mem-ctrl/c/f438dda7268b822caae9f1b2824082d8d663cbb1
[8/8] memory: emif: Clear invalid custom_configs in get_device_details()
      https://git.kernel.org/krzk/linux-mem-ctrl/c/9e21906a85bdc79ede434a30ed77f5c42613065f

Best regards,
-- 
Krzysztof Kozlowski <krzk@kernel.org>


