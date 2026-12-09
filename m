Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAC1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EPM/SZfz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLqe/LAz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p9Wk0IghuP1mEyGp8puGxjvO79psRZpIh5nm51QGY5Y=; b=EPM/SZfzKhJkFw
	a784WRnoZPtfti4AuLc5Fjyy6jDF4qvnGfW2Sxa/8eKSHBCqPcBmMWeAaOi5gukOw8hwEeNbvRyw5
	25GdwqPbaJ/mPvYmfle3VEB1kd2YDhsvZLKFoC3dFqNE8NiST4imZ9Wk43iTNAQIYi2ZhKCM53a70
	wIOcDH5LHF20Ufu6WKHXIHWgKrAre4JbtCgEu2mcP0FMRUkxbKjnR+W7/6QRJSmPGzlXfHMGIxV7/
	Z6nGWfvweVs9QOrfsq7GvZeE+zKGkJY+Ue28/+STjm7frQ7+69dIp/9PGsO4xmeWSoy8veP9rmxY4
	J8WU0MeB7vP3wnFYf1dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKOt-0000000CbsX-0J5a;
	Wed, 09 Dec 2026 16:20:15 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKOs-0000000CbsQ-1gU8
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:20:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C3B0440B0C;
	Wed,  9 Dec 2026 16:20:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDD3F1F0092B;
	Wed,  9 Dec 2026 16:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833213;
	bh=p9Wk0IghuP1mEyGp8puGxjvO79psRZpIh5nm51QGY5Y=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=PLqe/LAz9NExt94rDw6eSGmFoe926eciYtPD4Ts+qf5Aeh7QYUxol9Zt+af1CjKDb
	 uFYbnBdhigG+8Yy1XQVIEdHFGKpKRlDLfsIdlyyeWud0PqkbEqCV5t99kHpFVZ0Qyg
	 u2X3r9W+btWpGy8Erm7KuKG4lraLPmluTZnVWeyJ4t6ta/BkVIRr07BNKq821BHMw1
	 /sPyhTIMFL/ULT95cGTqGpE31eBz/GDws9I0XcYL5bgT+iLZzfbB7BJeaSww9RQEoX
	 7d5UpOggFLjre8xq/916ScTVrF+T29uhiTI6jpCmTO4guphTkTy4hlVSbNkn9Sgs+B
	 lLMdwNKSnJ//g==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 William Zhang <william.zhang@broadcom.com>, 
 Anand Gore <anand.gore@broadcom.com>, 
 Kursad Oney <kursad.oney@broadcom.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Guenter Roeck <linux@roeck-us.net>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
 Ulf Hansson <ulfh@kernel.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Linus Walleij <linusw@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-hwmon@vger.kernel.org, linux-pm@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
Subject: Re: [PATCH v6 0/6] BCMBCA PMB power, clock, reset and hardware
 monitoring support
Message-Id: <179683320689.90236.9542022765678895560.b4-ty@b4>
Date: Wed, 09 Dec 2026 16:20:06 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 22 Nov 2026 21:32:25 +0100, Linus Walleij wrote:
> This is another of these big upfront design binding and driver hoards
> that is the consequence of adding new SoC support.
> 
> My stake is to be able to boot and test a full featured Cortex-A7
> system and the BCM6846 XG6846B is one such system on my desk.
> 
> It's been cooking for a while in various prototype forms.
> 
> [...]

Applied, thanks!

[1/6] dt-bindings: mfd: Describe the BCM6846 PMC complex
      commit: d26e66e5b7d3fa7bd30e260d412403398d6d4cf0
[2/6] mfd: bcmbca-pmb: Add a shared BCMBCA PMC3 PMB transport
      commit: c18d82452f2d36cdc1b2a5e42455f4b3862bc36b
[3/6] pmdomain: bcm: Add BCMBCA PMB power domains
      commit: 5c9ef8259a920f6eb202635f35afbf33dc108bd8
[4/6] reset: Add BCMBCA block resets through the PMB
      commit: cc44d6ff598735aea99d210b69c592798b27e4bf
[5/6] clk: bcm: Add BCMBCA PMB clocks
      commit: df90afa04a10eb8b2a0e89b12c8a158af0e53094
[6/6] hwmon: Add Broadcom PMB PVTMON monitoring
      commit: 4efdb1cfdcac615db6f06325aa37a0a8fda4dcb6

--
Lee Jones [李琼斯]


