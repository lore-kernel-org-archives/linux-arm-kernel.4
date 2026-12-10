Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD3F606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UIqC1czc;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lWsPOOAB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WdVczElWkIExQPtwPsRs6mxgxVynygF3exje3MqePDs=; b=UIqC1czcGNQvl6
	dqL2mgF+lCs7ptgPAiNZu4OZ7i5yWqUAkgi7gZoMGZMnVCwyqZlQHY6C+ShhZg1l2HbnE4Di7yJ24
	nM5NQd9Pi/Wmo6IHHh3IkQVW2aybFoxBh1cTWYPrG/GKZJk2jn/Dme+mnjCDU/3cnAXkOI+Ctxk0u
	tQAOARlr+fDUQJ19VUkgZw+IHbbIlXVKLrrDVpQwdzx2lzOm9oEm7tLtzzW+Q5CIbVKGNhKg9y5QK
	b1MWi0AYowpJ3HTtRNQpWyVXnLlQozMj5HoPnLVU1qhZFTF0XwVZ49EmCI16M5QH2XwP9pPRVRTF9
	9YlUk4KtjwbyYb1Chicg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRpo-0000000DUYF-3Y6j;
	Thu, 10 Dec 2026 00:16:32 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRpn-0000000DUXr-1BGm
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:16:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796861789;
	bh=WdVczElWkIExQPtwPsRs6mxgxVynygF3exje3MqePDs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lWsPOOABcwQMmjE+KvMGUmut1IRUnbj9TFAs73Vqsh3qbGfr6tr13iJweFUNUp9M4
	 83p1hJJlDDBFcyku2qXLP/sLlt2hnXtuOhcIYkM7k7lgHbKU1LkBUfL0/sU9Pe2XzB
	 uuleVaGYDOhyoikPiS6ezkr/f9FrqnIMh8jEvgHE5Itapc3d9kJesYLOuzHxzmmXOV
	 i8XIeT3sImYpgygHusuBBx7vRPwGmCD8df6Ff15s+HT/XnEyZt3foLDgY16xf+byhk
	 HOnp6kj6zXDxtYABxXqNFAGGGVHeKpxrP9yJwoOGM8K4fEOqaVCZ2G3BGpH56fmhnV
	 mzuIokepkIzSw==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id A54336017F;
	Thu, 10 Dec 2026 08:16:28 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, Dirk Chen <dirkchen@amd.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
In-Reply-To: <20260828-anacapa-dts-amc-v1-1-463eb4e6a6a2@amd.com>
References: <20260828-anacapa-dts-amc-v1-1-463eb4e6a6a2@amd.com>
Subject: Re: [PATCH] ARM: dts: aspeed: anacapa: Add MCTP I2C controller
 node
Message-Id: <179686178857.1989849.1676938088511572505.b4-ty@b4>
Date: Thu, 10 Dec 2026 10:46:28 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161631_530433_ADA5ED2D 
X-CRM114-Status: UNSURE (   6.99  )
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

On Fri, 28 Aug 2026 15:35:38 +0800, Dirk Chen wrote:
> The Facebook Anacapa BMC uses I2C5 as an MCTP (Management Component
> Transport Protocol) bus. This patch enables the controller by
> adding the mctp-i2c-controller node under I2C5, with multi-master
> support.

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


