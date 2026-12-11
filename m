Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE824606A334
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 08:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Yf4ue5d;
	dkim=pass (1024-bit key) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=GsVfoRea
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QwFsTABIhhnL6GXw/RoitMAsRyvarENfyojwosOXxgM=; b=1Yf4ue5dyWw0a3yZrvpPmy2kfp
	5R9ohQRk9ojIAxXr3ViK5WSmooKn7Uhmr1XQdxWRGjHNpQwk67VpVP50OT66CB8y9LcRSlV0Z9TuY
	WidoFBH7BIMEpGfEP6UuPKXskE3K2mLH/wN7l48lFlgzeMbZH75oByOUTcDjXe1AEOuKMwOE/NEOD
	xGhdOY3PLbLQy13bWvu592Uq2NNQGF7jPoD1X+L+7TvSvOhJ/ATRdd0t2Ffy9ygFhozGbkjU0dqFn
	PQXwWTLEAiY24IhYT86hXnCXNhn5rg/UIkE3MqdJjyKOR25a1BslIRlkNDWLgJlfPWbrIWxk2+FP6
	w1OnQRAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwT6-000000008Da-1Sdr;
	Fri, 11 Dec 2026 08:59:08 +0000
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwT3-000000008C8-1NdH
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 08:59:07 +0000
Received: by mail-dl1-x1230.google.com with SMTP id a92af1059eb24-1b5d5f9938cso335975c88.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 00:59:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796979544; cv=none;
        d=google.com; s=arc-20260327;
        b=YnGTT1FiXHd9STMrjyZ4WQCsJoZncT7HXB72cqWQpMqOnJm31yjWpBgnN3DSdhPGuz
         iWwxIqNQq8ZgULxHQ7w7a3ez0Qhso2F88HBS/uXJ62HkbDBABcPi4RAe/WqbA8I4CbRP
         X9kyfZmOKuobj66gOzSWk9LGlxFAUAoVpzcZf1S8Aku4TC+wITaqHOjk6BSEq/4UvFM2
         Yy6dg+BK2d9+Pce6GYNd4jfRUoG4Q0o6i1HG2/ukqefAULI2Z1PLT9RncTUieUvlCDX8
         z1BoL2HsAdT3GlH+31Kj6/RiW3Q6uz7cPqfS3vypKE52MqUt6N3C/u/PJreJCqMZZ7a+
         CFFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QwFsTABIhhnL6GXw/RoitMAsRyvarENfyojwosOXxgM=;
        fh=m26yRGtMadXg5/AucBAx2s+Z2Axts//m4X3MM/YWeCs=;
        b=M0RNt3/Nk8XxXyudGfbwUsFsnTD21PRv//nXIGlARpjPUB7ahlzRrGDszvG7WD9xnO
         ztafu3nIaDFqAZP7cisQiFUSdMFZUVJ7WEcdO7gpaubzRZ2c+S780QJxA6AP9KK7j+Cv
         Prxp8B9TJJRtO/eQvGkNkrPHgaE4fLIQgerJ01Chuaf9QLZw2QquXXt3cKeni5cpCrO9
         8CBe91Ml45kUjyUUwE57BDiIpZ8FvxYhvttmA1TRLk6WqxTWx0ejDPeTRkF14/6hLsxU
         q4LqBoTEhOxnxxGuJSr3tvzLZEYO0qQe+yUyx3O2pxUAofAtkSakewEB05eWOoDyPQiY
         LTBA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796979544; x=1797584344; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QwFsTABIhhnL6GXw/RoitMAsRyvarENfyojwosOXxgM=;
        b=GsVfoRea49Z4OAPR6TzeMgzEb7Bgsg9ht4qK1uTH6gaY56iSt93qZrVYJ/oin7jUzx
         LEAMtYrXCVdIo7eSTzeeWJC7eZgwmjdB3udKs7kNnYhegs/7M9Exc1SDAFG0blevZYeu
         fBb9GmqhBNimE3Q2UW+KAmQdHFgLzXpRR7IPQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979544; x=1797584344;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QwFsTABIhhnL6GXw/RoitMAsRyvarENfyojwosOXxgM=;
        b=MNfM+L6qDYXpqHPxRdTOV98jM37v7mmgTDRH5HNAzEvhmy8ukDnUxUbITij3S4caEs
         L48sMz//SkwgFvPLUcAgmvqW6usx5uKNFO/V6Bxn3B1x/u6tYgvrQhwKxX1HdcqfqYX9
         UFU9t0blP0l8UtLKFMwM8ZocyZ3dfYjNlC4P3AQy4FVBQpUeMzaKxSrg4teUy+QY1toh
         S2u0ILpufRSSd3ezJzHSnOVQx/RY7N+zn7SVEr7RJgqwUMy/TxSOW7yKyPSprFSBeBL9
         2I1Ktu0/2UvUHUCOnuDb7i2ZlXRmGs+hmQ02jQ14p7YYGvK5XT9wTJPtEgn3Tt4aPVtA
         wpYQ==
X-Forwarded-Encrypted: i=1; AL+hErGB6Rg/0zW11qNdlO3LAPMD/5eRh7J8/ivnFwkl+a9ajPZzlaokbnI1yvpSP2eLqqR5BTPe1W0tqbmeLZKZGCvO@lists.infradead.org
X-Gm-Message-State: APuU4Z+6U9QzKZtoMv4ajbRe3glwU5RO7SXtZditZygI/LkqLygb79tg
	fXeVdvp+y/4e3voT8G6fz7+TGP9LUDPt6/6/Be9ZC/3ugyBtiiodOk0N6jhCJB/OEQy5Lzq0lqc
	5hj7pPIczK09FTo+IvxIedpEKsPw32H6DANb3VsXGAhohAhIp5Qa704skYra+
X-Gm-Gg: AZFdTZfXcGIHlGtsGL9pzSfqyE1NF+vF1f986V+bhYtasH2WhNH1b5nDMk3HVb/Lgwp
	mPoD0qbub/7eAHQlrzJQ/NojKVkIE/UzAmYzzVQFLZY5OuwK/YDMBdC1kHj11GapQMWbIJ/Dsrw
	CEbHh7K4ti+2ShFk8+/2C5NAnd5kuhs6196/i0hU89bM8JUahyEb2lLmIIzB0xM4hQGEsEc64e5
	6vOKS55NtJvvSuDPfCTuI6dw0ZICOnCw9EY2nVB3W/ebmWOYCwrke4DktoYrmDR7V4hCIP7580d
	jSteoUjBq1LDN4QcOXBooHbC2hYrdaPE7knpb9wuvSwert5nLkYPDSqCQIVTQ8QYOXKPRDs1e+p
	OTznPSEeQ0EZAcg5m5G3wLePUjHaw+XiQ+RZQeF/vArG6jzH9MQSmY6lVIm8m
X-Received: by 2002:a05:701b:450c:10b0:1b5:ece8:4a48 with SMTP id
 a92af1059eb24-1b614e1c806mr1719913c88.15.1796979544097; Fri, 11 Dec 2026
 00:59:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210082710.7-1-emfox@debian.org> <20261210082710.7-2-emfox@debian.org>
 <20261210-aviation-catcall-6e911dcccdd3@spud>
In-Reply-To: <20261210-aviation-catcall-6e911dcccdd3@spud>
From: Daniel Palmer <daniel@thingy.jp>
Date: Fri, 11 Dec 2026 17:58:52 +0900
X-Gm-Features: Aa3M54pkwMQRYKYleiko65RKsDUZ5cQDhoPGUMwUdOijuF1ZiLEmDUshMqVKVmw
Message-ID: <CAFr9PXnXe0JD1O2gu3TUWSZD630ue2dKNKk7c6Ts=S-34w_uVg@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: clock: add the MStar M7642 eMMC PLL
To: Emfox Zhou <emfox@debian.org>
Cc: Conor Dooley <conor@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Romain Perier <romain.perier@gmail.com>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_005905_589099_FA291A2A 
X-CRM114-Status: GOOD (  11.45  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Emfox,

On Fri, 11 Dec 2026 at 03:54, Conor Dooley <conor@kernel.org> wrote:
> > +
> > +    emmc-pll@1f247e00 {
> > +        compatible = "mstar,m7642-emmc-pll";
> > +        reg = <0x1f247e00 0x100>, <0x1f201790 0x4>;
>
> This looks wrong, probably the "gate" register region should actually be
> a reference to some other syscon.

If this follows its predecessors: There is probably a power on bit
somewhere (pm domain?), then a gate between the main clock/main pll,
then maybe a mux to select which output of the main pll, then the
clock itself. The clock tree on these devices is pretty hideous and
wasn't helped by some of it being in the devicetree (so I could
decompile a devicetree and work it out) and drivers manually poking
registers for the remaining bits.

Maybe looking at the devicetrees for similar devices in my WIP tree
(https://github.com/fifteenhex/linux/tree/intern-miyoo-master/arch/arm/boot/dts/sigmastar)
will help?

Cheers,

Daniel

