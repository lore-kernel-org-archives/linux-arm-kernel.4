Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DCA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 23:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QUh8MgAg;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lzEOdGe5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wqNSWMx59O51xpz1+8WQATjs697l3sB795bimgJF+Tw=; b=QUh8MgAgaeri7a
	GQWh3Lg6SkefnZyaxiIUQoFEsDyOMJ5Mj9WlSjndLJfHxRN4fXwLNYRmqz/hMBz//x4CqwZ62OPOb
	vmYFmoAZ5LbfO2Gqk5arPlcyPsiRwg+K3hgL1+HfzcWjzOwEYnlTmsFq17/5JI5CzBO9vN07JSxmO
	dajqwsjUi9hQVSgjBHnftN59WqGhq1TkxrAMCHvmiTQAMFR5hf3p2+WFlZD/b0ExShqh1AujIYXSk
	Q5uq5WTBxhmXEYDzcCD1E+TzO9oMUHUUnTFKEpder++NGmDh8GbuC/34f66mJAXAcyoo0ULAqoM9p
	c8JfPY6fO1xajctxXtqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRLi-0000000DSZ7-3H3c;
	Wed, 09 Dec 2026 23:45:26 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRLf-0000000DSYn-41bB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 23:45:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796859921;
	bh=wqNSWMx59O51xpz1+8WQATjs697l3sB795bimgJF+Tw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lzEOdGe5XjlD6cWq8bHWu/W4jKivtavOch98bc76v/QKVNlC1CPSL0Bbumea+tC0H
	 t+vK5BA2KPgJ34JHdwcBBDKME/bMuC76Wx3dgzSMy+0gQ1bSYlSjAoXyScD6zeg2np
	 9+S7hB0VAXH1iOwVXckAQsEtfI2DZ6ypOaFa2E2kEW8o/XebnPS/3EaSPao7wIndwx
	 G0+YRsUsn2n2NyOTePp2T332GGHIw4vGBZwejdQsqgIzmVRgp/+cu+Az3r8C1hUMwx
	 fA/1uQ4pRYtYN/J0K15FRcCo7pXAgfPCA0Kefpa1VB42D3dtwiaXymA37Dp8XNU/Ki
	 fVGYVtK84rxyA==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 5715F6017F;
	Thu, 10 Dec 2026 07:45:21 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, Carl Lee <carl.lee@amd.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
In-Reply-To: <20260909-arm-dts-aspeed-anacapa-add-nct7363-fan-controllers-v1-1-f84ba4254db6@amd.com>
References: <20260909-arm-dts-aspeed-anacapa-add-nct7363-fan-controllers-v1-1-f84ba4254db6@amd.com>
Subject: Re: [PATCH] ARM: dts: aspeed: anacapa: add NCT7363 fan controllers
Message-Id: <179685992130.1878432.6432824795715281873.b4-ty@b4>
Date: Thu, 10 Dec 2026 10:15:21 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_154524_217717_7BAA78DE 
X-CRM114-Status: UNSURE (   7.37  )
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

On Wed, 09 Sep 2026 16:25:02 +0800, Carl Lee wrote:
> Add two NCT7363 fan-controller nodes on Anacapa I2C mux
> channels and define their PWM/tach channel mappings.
> 
> This matches the fan-control hardware layout and allows the
> kernel to probe the correct fan-controller devices.
> 
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


