Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F3D606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 06:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SgjHZxjV;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=GHDIpbWy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4r8DgA5Kaupd3ieGrRBTZJiw6ttyDMPxKrOIBvhwm6A=; b=SgjHZxjVdi9XIv
	rQslaVXeh6r4G9dZIZin3fHCwHLXRb+9pi9YH4s49cTTx/13BY81sxRJuL/M4GzOt4/HTty9Lzs2x
	6IwN5qeLboWBILih9QmLQ66mdrJQmWD//1AZOlb0s89SqEveuAYrQFFpMDyLTxX9HP9hXyc6onsG8
	nGDzCFbV4r6L5hJJ7ZOYAu53hvTXg2hzWbwuwxdlGLz9cOQ8LOHJ6es6GLxRXqTq74GyCLWFnQX9F
	1w5zBOIPUSvyD0rHpF0Rm8au4tq1cJJu2R8xr9zCANoYqVlpLAdcvFhW26eIrBkDHpK98fGuEjm2N
	ZMe14dvzpkYuMHMAjBzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSIj-00000004iXh-37Si;
	Mon, 07 Dec 2026 06:34:17 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSIh-00000004iWo-2RLa
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 06:34:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796625250;
	bh=4r8DgA5Kaupd3ieGrRBTZJiw6ttyDMPxKrOIBvhwm6A=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=GHDIpbWyOwETIT7wVxQFtAHZetvxjS4+scCQvk6zni5OSvyZrBNO1UjeeYZCS8box
	 p0cLAA+vOFjGudRZa1ORJPIzNy+XP4pQ2bsFjkJ2Z45kvj7mtQeWk0xHsQwBz3BkRE
	 OYhEjlAQsalUOQi/uZUisVB3DP4mtWUl/Co1ol7f3wXEfwMTmlFvsLahgoOf85pfFp
	 TvVC548+aNMJ3LX2ts1oMxVXjxch8FkdcTnLFYOFhg8B+fobp+xU2yuRIO3EotdfmG
	 CVNeN8FOaDgFn2iBGtfeTjWf4Ji6UXfDKhodbJ9ejBgKLF8VbUvyrE3FqzR3LbnqJ5
	 A2Eu16x2enh0A==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 5F3E86062C;
	Mon,  7 Dec 2026 14:34:09 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, patrick@stwcx.xyz, 
 Eric Yang <eric.yang.wiwynn@gmail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
 Sean He <sean.he.wiwynn@gmail.com>
In-Reply-To: <20261111-yv4-remove-ff-nodes-v2-1-aab5516c4305@gmail.com>
References: <20261111-yv4-remove-ff-nodes-v2-1-aab5516c4305@gmail.com>
Subject: Re: [PATCH v2] ARM: dts: aspeed: yosemite4: Remove Floating Falls
 board nodes
Message-Id: <179662524933.3299811.248528778541356983.b4-ty@b4>
Date: Mon, 07 Dec 2026 17:04:09 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_223416_130074_8994A43F 
X-CRM114-Status: GOOD (  10.61  )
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

On Wed, 11 Nov 2026 10:04:03 +0000, Eric Yang wrote:
> The Floating Falls (FF) board connects to the Sentinel Dome through a
> connector and carries a PCA9537 GPIO expander at address 0x49 and a FRU
> EEPROM at address 0x50 on each slot I2C bus. No system currently in use
> has an FF board, and its connector on the Sentinel Dome is not populated,
> so these addresses never acknowledge: the pca953x driver fails to probe
> the eight PCA9537 nodes on every boot and the at24 driver does not bind
> to the eight EEPROM nodes. Remove the nodes so that the devicetree
> matches the actual hardware.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


