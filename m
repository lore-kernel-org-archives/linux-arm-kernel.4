Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E2C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RX5Av684;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNOfRmE5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yH9ER6jAgw8OS4z9uYv7keYGTuDlfPbdyRwbX1RFKvA=; b=RX5Av684QeIngpXGYSUcN4610q
	lzzb+xOiUhVGlEOEKVex+rlgwj+J0vwg2nQ8wlnJTm0pxCKqB7+l9kajCshJRi9C219o6dbWhRSUw
	uRmyyJbI9pVWrVjMWQ5SyHLqh29Vkrr0YnSmJgL/RuBBAtSk2oWZqX/MG4JOykkPjpLUxjMFCguDT
	2rhgd3Nu9/LinGhyVugk7ZuZVR5rZ1vNigSX56LFGm9ZgU2zuQBOJelk018Shz2EMXSb+GmwQcoCg
	rx2iDUV1XLdQXu2mgKqaFWdX1VwbMRMUzyf2d0dVarbg1m4kFNI6fc5HaRonwVsVEBz//iGO0c9a7
	ks9Jr8Ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawvI-00000009MSp-2FNk;
	Tue, 08 Dec 2026 15:16:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawv8-00000009MR8-1Muq
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:16:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B409B442D2;
	Tue,  8 Dec 2026 15:15:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CD4E1F00A14;
	Tue,  8 Dec 2026 15:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742957;
	bh=yH9ER6jAgw8OS4z9uYv7keYGTuDlfPbdyRwbX1RFKvA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bNOfRmE5dQ2qTqpTzK6YZnpC7/IFzOrRYTsK5zFP/1yFXL6Cx6aQuK9dSeWDYt8/W
	 mLF4FITBHYoc8P1gKrsgBvQ0MXyvWe4/8J+xkZOENRR1kILjQezy52DdLJCcqPJvV5
	 KJ7A/GpqNhTgIj1gQOjH6caRE2wQEDsA3FwH5EPK3uu7IvEmsHrIKUmDSpKJh3ykm/
	 auquz+RHGrnJLeXkW295xdi/k+JKRdZqcBcXjHPvdOQNGoCveNbRZeycUwerZE/yFB
	 7LpDRuucTwFyaeJzKCQlM/EO6MuY0Opn4LlZ1TLNWD8WUm49y1yTtBgpePgYmkS7Us
	 fdChpeGwCe7uQ==
Date: Tue, 8 Dec 2026 09:15:55 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-perf-users@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	=?iso-8859-1?Q?Beno=EEt?= Monin <benoit.monin@bootlin.com>,
	=?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	linux-mips@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org,
	Will Deacon <will@kernel.org>, linux-doc@vger.kernel.org,
	Mark Rutland <mark.rutland@arm.com>
Subject: Re: [PATCH 1/6] dt-bindings: vendor-prefixes: Add arteris
Message-ID: <179674295465.141585.16929963503553756683.robh@kernel.org>
References: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
 <20261130-flexnoc-pmu-v1-1-76c1ecf6f188@mobileye.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-flexnoc-pmu-v1-1-76c1ecf6f188@mobileye.com>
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 30 Nov 2026 14:51:09 +0200, Vladimir Kondratiev wrote:
> Add a vendor prefix entry for Arteris, Inc. (https://www.arteris.com/).
> 
> Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


