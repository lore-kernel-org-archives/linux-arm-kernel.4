Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B9C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 00:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qPZxZqGW;
	dkim=pass (2048-bit key) header.d=mleia.com header.i=@mleia.com header.a=rsa-sha256 header.s=mail header.b=fSmEz42C;
	dkim=pass (2048-bit key) header.d=mleia.com header.i=@mleia.com header.a=rsa-sha256 header.s=mail header.b=fSmEz42C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TSsPfXWEmlWRlu0AemqcioRW5go/FrAx/DJJx9PK5Is=; b=qPZxZqGWLovBPv
	xBC4yUW8xU81Bn8We531HsZMcNhwENdNI4ptW2elLGxQ+KzNQtoPVB0bHdcp6OR7D9aVrMLDOltdN
	huPFnQ7cVzYSDin8Eo07IgqtZnIOu7Kc5wP4ytWg31jUjwHStg0l5HbSyQtfgnn7Ve0zYzLa0uumu
	ZGq2OBv9YdAzVnGDqu5wXZIhkWnar/RMXXYsHtnDYSZXAlkW9fG+dBJYroqBGahXl/vo7aceBhNov
	edp3X32uXXQn1tTF82mXVtksPErm+EeSCDNEcTrFgXLq81Gx1StQFgyyVygE6uxC+aCHiRz3G20c3
	aOQzydyZo8dqzH3zKP/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaMmv-00000004HK5-08XT;
	Mon, 07 Dec 2026 00:41:05 +0000
Received: from mleia.com ([178.79.152.223] helo=mail.mleia.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaMms-00000004HJq-039A
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 00:41:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mleia.com; s=mail;
	t=1796604056; bh=SvRriOFa8aOtVQj4T9dJlWkXyM45PYpMFTNzpdrvXkU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=fSmEz42CtoqSDIcEBV9EMik0sCYDkIhuVUEjX2tY4CnJy9r+SKL6gne7LmVMYSrua
	 mvwhCylRN6gmgmR2qfvG3ZIW73DBItKrMJJC/F8STqs+bwhampPiuJPXvzmP9zuSdO
	 QJPmFh4aKttn4J/t0oSpZlZSosI5+pZad+eyvpmLpmJWHT8UHMVDFwoWEGLoRbACgE
	 k71i17591Wp1RbWpkZBzZZK7hAQ9Giqte5gCGy4xnYBdT95e3UKULL/nBff/y/t4n1
	 XcK2eMprrPYg17sSJTz/R+24TyLLnCuF1JT/J0wb/lNhPjKZ9VzT0SmEUhTMHZrP+a
	 URAdfJADh8OtA==
Received: from mail.mleia.com (localhost [127.0.0.1])
	by mail.mleia.com (Postfix) with ESMTP id A3F54417139;
	Mon,  7 Dec 2026 00:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mleia.com; s=mail;
	t=1796604056; bh=SvRriOFa8aOtVQj4T9dJlWkXyM45PYpMFTNzpdrvXkU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=fSmEz42CtoqSDIcEBV9EMik0sCYDkIhuVUEjX2tY4CnJy9r+SKL6gne7LmVMYSrua
	 mvwhCylRN6gmgmR2qfvG3ZIW73DBItKrMJJC/F8STqs+bwhampPiuJPXvzmP9zuSdO
	 QJPmFh4aKttn4J/t0oSpZlZSosI5+pZad+eyvpmLpmJWHT8UHMVDFwoWEGLoRbACgE
	 k71i17591Wp1RbWpkZBzZZK7hAQ9Giqte5gCGy4xnYBdT95e3UKULL/nBff/y/t4n1
	 XcK2eMprrPYg17sSJTz/R+24TyLLnCuF1JT/J0wb/lNhPjKZ9VzT0SmEUhTMHZrP+a
	 URAdfJADh8OtA==
Message-ID: <bf906087-5aa6-4cef-8f5b-dbd1dafa55a6@mleia.com>
Date: Mon, 7 Dec 2026 02:40:50 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] pinctrl: replace remaining GPLv2 license headers with
 SPDX-License-Identifier
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Kees Cook <kees+treewide@kernel.org>, linux-arm-kernel@lists.infradead.org,
 linux-gpio@vger.kernel.org, linux-arm-kernel@axis.com,
 linux-omap@vger.kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>,
 Gregory Clement <gregory.clement@bootlin.com>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Linus Walleij <linusw@kernel.org>, Jesper Nilsson <jesper.nilsson@axis.com>,
 Lars Persson <lars.persson@axis.com>, Tony Lindgren <tony@atomide.com>,
 Haojian Zhuang <haojian.zhuang@linaro.org>
References: <20261206214944.225180-1-enelsonmoore@gmail.com>
From: Vladimir Zapolskiy <vz@mleia.com>
In-Reply-To: <20261206214944.225180-1-enelsonmoore@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.8.0 (BSD) ) MR-49551924 
X-CRM114-CacheID: sfid-20261207_004056_690104_37F9AAAE 
X-CRM114-Status: UNSURE (   6.75  )
X-CRM114-Notice: Please train this message. 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_004056_690104_37F9AAAE 
X-CRM114-Status: UNSURE (   8.12  )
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/6/26 23:49, Ethan Nelson-Moore wrote:
> A few remaining pinctrl drivers contain GPLv2 boilerplate text in
> their header comments. Replace this text with SPDX-License-Identifier
> comments.
> 
> These changes were largely scripted.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>   drivers/pinctrl/mvebu/pinctrl-armada-37xx.c | 5 +----
>   drivers/pinctrl/pinctrl-artpec6.c           | 5 +----
>   drivers/pinctrl/pinctrl-lpc18xx.c           | 5 +----

Acked-by: Vladimir Zapolskiy <vz@mleia.com> # NXP LPC18xx

>   drivers/pinctrl/pinctrl-single.c            | 5 +----
>   drivers/pinctrl/ti/pinctrl-ti-iodelay.c     | 5 +----
>   5 files changed, 5 insertions(+), 20 deletions(-)
> 

-- 
Best wishes,
Vladimir

