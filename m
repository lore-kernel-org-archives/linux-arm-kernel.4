Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6F3606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 16:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ct6GceWU;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Dkh7jTNm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X7y10kKK5avppYK4gZb5omdkCit1VOX/sKNyz8cJ4k0=; b=ct6GceWUsUbGRz
	Gq45rjQhHv6jvfF6xdZArABeJccNmNCZ4PLCJwqJJ1nMh4gCCUIAM+91L9oTaQaFh94QBuShh6Vq7
	aM+k7E17X53qaydefbi4ZfB8Z8rWgUxf2JlQc/2Tz6mTuxfdEZqgBGyggfsG6Xq8gtfYmpq+SuEWu
	eHGV/KxqdK5PKUtnmZbeWivumOc+v2ZcMjiI3wygpfcCsKzdYO5MAYoPvacIUOh8+2KlciuUV3fxq
	vcMlauX5WL9RTvYvSVECZQIzgX0ts0elvAnRGfnTJ01ros+Bit0Q1nTgAcfFxiY2JQOuu9mbNwNo4
	+YETdmv7rLeJrK4b8fyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8mG-0000000F8f7-17m0;
	Thu, 03 Dec 2026 15:31:20 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8m7-0000000F8X7-3PiQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:31:13 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo787220f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 07:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311870; x=1796916670; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X7y10kKK5avppYK4gZb5omdkCit1VOX/sKNyz8cJ4k0=;
        b=Dkh7jTNmSqejYCeFtF2y5TfjDaRALw4N5LL5S/SJWIjLkUx4IXUp7GsFjFJMzN2nx9
         Y5JG2LkCGYLmGp5bNCAQQv/3yxroxB5qwkyeeTzdeHBkZ1/BILe1uvcvibX+dMtd0WKG
         Qv6hQLbGkUWG6z0Pbf532IyscruZsktuN3+EGsZM2QBDZKEEk/h/dyRXUWKK6jPtS5tW
         E2dxIHTB+ffsDJYEoOD40DqF2WGFdL75+ME6P1hYQXk8YBnT2VAo0kjx8/sOqdlq0+k0
         /K82ZHWGR9CZvH2SNrrrPAMALuogkBsSEqj6Y6BeXIGcvHruRDR2jL3ozEHdDUqDUKyx
         jXkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311870; x=1796916670;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X7y10kKK5avppYK4gZb5omdkCit1VOX/sKNyz8cJ4k0=;
        b=zRoaPOQwYnapnfmqM2riVeIuNdcBc/ET3TyxDNE5+8lXiHi5wf77HJnECWEBb4L/ly
         T+e3kqBQA7KEnfXCHAG7O5p8Yl/mXeTuWuJW6q/OYZdCMMHTH2RZv146hnRezqQo2GJF
         vhdITObGxtdCPDexi8DGmlndx01JT0VsTh2xajCsk4weypG8eZ5VCq2CXvrHx5jVG81C
         vJvAtJwDGE1pcAuOzJghFvF4Q3bMLLymLtIi0gIgte59MESQEYTrE7BlIVjNBRG/awpz
         kqoqdFCjL8S3/ExhVtyeZ6jKv7nA6vSuUlAKjVT0CTws4giDweaN7qMn1ooNhh3fq3h0
         SiNw==
X-Forwarded-Encrypted: i=1; AL+hErEXXh+hTBd4F/L6h8H0EBPmjkKkBK8irx0SiDjEZXazWyfpqE1nZy/oNd0wqB2Klm+juLZ7fyWOvJ+xU3igTEYK@lists.infradead.org
X-Gm-Message-State: APuU4Z9Dik22Ci21ZTe1UU978Q1/0zZNVCieVhzzPRVH4fAbAcHtPNph
	ei5ePi4ZO2JhIqb284I8odvuuxFN2gTJslMgJYEMQ4FF1pXgrZNuCCU3XftFdbxdWhY=
X-Gm-Gg: AZFdTZcj1/6j6IDXZrWcTYHgvUUk8u37WKfVb95XwigxVbAW4Z4WxWFICl97LYgrA/l
	GTroIgNtIPduLwTaciGMoi4cntua6RowpHv7jStM7ER2O6c27+IESc2PcPWuXuABT/EJSIz1M5e
	1ASHAI4sZWBB+1pr/bu4d9iCj+BUpMnaVuI0KmzhYrAd5ZxTtGubk/+TWHys3bh+ff/GA79hGjc
	0/dX8+hAldw0u99C0RWvkPJdE+LEj/P8r32xKGAXuArpJ4OJkh0ny7RDICgWnRtmQ6KIbQ7ypgL
	fKpOrztWjmXAMuKhOYAB7s/YV3mlyz/IaNlmL9NZZe68whe6Fu6BHQEKh6Dd8qcvC0XZ2tbcq4s
	GajRT7qwRNcbcP5VjAEgsvXmcD37E6K+/Us+GV/akNw/84yHiRfnUolL7LGGmL7QdIZGwsvy89+
	h/0laPaEz0SmTP2fkKZLTK50OgG9L3oBR7HJtjEtWh7oldhG2oJf+lIJeOA86fLMKnTIkQExjL1
	XDh2TnEHCIhegccqmcUkWU/6xR2eEU4qVY7kRNrlMh70SqegKkpXy8cXRtdXHemmbmBNdrYPngW
	jHOk/81tXZ6e8VV+7K3amffuaDEYHmWKoYVeiGCwdY7U0tPoow==
X-Received: by 2002:a05:6000:1446:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4cf4461487cmr5608940f8f.1.1796311870089;
        Thu, 03 Dec 2026 07:31:10 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm97527832f8f.14.2026.12.03.07.31.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFC RFT v3 04/13] clk: meson: axg: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-4-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-4-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186463.3767986.3442138496590879190.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=422; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=QoltHJlAZ6oI7PsJJGXKPstQD4D6TdGAHNVz5elaNNw=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VY//ER7DnekLzhXpby7YvbW5ktt02bmzS9+06xQt
 bJQQX1eRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACaytprhf1Vc47+jq/xVP+zf
 ZLHsyLQ/053Ucm+Izanesl6PMbfnx19Ghv+93/WFH1aray+K5N2R8SrBurtZbNeMeVsOuS1/nnV
 pBTsA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_073111_877277_42E62B01 
X-CRM114-Status: UNSURE (   8.44  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.
> 
> The GP1 PLL table lists contiguous multipliers, describe it with a
> pll_mult_range instead of a table.

Fix the description

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

-- 
Jerome


