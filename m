Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F241606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 01:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cLY3K9AZ;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=m3dh/nw0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zRLjQqktjZ6Kzr1d60QFDsKXxakm02BhbMWd8CvQFXM=; b=cLY3K9AZTjv3cP
	y37MVtr0NFAlryWD2cKPyvMyagIoYmzowvSLmkQK/tJTPWSxAlJ9R5XMDSxxS5eWFA98HA9xZAlIW
	jB/SdW2YzBYWGRR/85Mq48z4GVftgFyCTr/NuQeSalpsORGdDXKAgUoDrhXiSZYMiia9iyTVURJIj
	29PAORiP/u9uSdZCgVIKIkNUWc7yoxc7jyKXqasIQp5gDZpBYpg4+Ekfk7lMwJxIh/cIs1a6Bkb7E
	Q99mS73x6gyT9md1Yu86Cjx3HNwnilmf73Zh4FN1+Xbsy70LGRCJxVw/UwlMRflIjYXYbKbQVRKVA
	Wgv6peS+Ms6VlJnCv6JQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6UV-0000000AftV-0Chp;
	Wed, 09 Dec 2026 01:29:12 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6UP-0000000Afsm-0HvO
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 01:29:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796779732;
	bh=zRLjQqktjZ6Kzr1d60QFDsKXxakm02BhbMWd8CvQFXM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=m3dh/nw05vzawHpjjtDHvbTR8C+6s72pFLTaeIWwuoGbOpjv4Bbgiv8rEJfySFGYR
	 KV+IAGBVFJ7Mm2S/wEi5tNifMtLlXMyCw0PaRh1AtAmdO8hz4fi0CTxFt2dOaQqtc1
	 K/LJPmsnP1HKRUha2PK9zD2ArV0fhmD9KShSH2wUvCbLKmQ7ej/X72tyJRMRxICR4T
	 B7vwR3pp5abBCZGq4Bd3BG6gHkKiF+CSqDv/imqXZSQI1kh4+AO/5r6H4zOxHpqpsT
	 6qunHyqiLJRqCo5Q291yNUzCEgr/uNTJtrvmn5nv3CuEie9FaaaO6HCaqKsrpUAPSV
	 5ItPSuJ4hbm4A==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id E7F1D607C3;
	Wed,  9 Dec 2026 09:28:50 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, Arnd Bergmann <arnd@arndb.de>, 
 Jonathan Cameron <jic23@kernel.org>, Billy Tsai <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
 linux-iio@vger.kernel.org
In-Reply-To: <20261021-ast27xx-adc-dts-syscon-v4-1-4fab164f10b4@aspeedtech.com>
References: <20261021-ast27xx-adc-dts-syscon-v4-1-4fab164f10b4@aspeedtech.com>
Subject: Re: [PATCH v4] arm64: dts: aspeed: Add syscon phandle to AST2700
 ADC nodes
Message-Id: <179677973089.481200.2235095180225965931.b4-ty@b4>
Date: Wed, 09 Dec 2026 11:58:50 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_172901_604569_26D768C8 
X-CRM114-Status: UNSURE (   6.89  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 21 Oct 2026 10:09:39 +0800, Billy Tsai wrote:
> Point the ADC nodes at their own syscon1 so the driver can correctly
> locate the reference-voltage trimming data on AST2700, where syscon0
> and syscon1 share the same device-tree node name and would otherwise
> resolve to the wrong SCU.

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


