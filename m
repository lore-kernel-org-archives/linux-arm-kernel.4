Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549AB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 04:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yr1oRziu;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=TWBGSX4e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4undgCqriwwo46Zvz4jX+nAiYI3pV3sA/DHN9Atmh+U=; b=yr1oRziueYdSOj
	NVY3toZ7d6ZbHapVF0AbCkawZa3GX/y/c4C2SF7VaE8LZNOp5SoVjXXWt7oHq48e2zDK1H3YbygUh
	nT5ycpCUVyPkcbUbw5lk6Y9cp5xeRDpLBsPfvxYCvs+rd6AEQbfce3VTObRrxfefOApHIU1SMNQJY
	ca+Sy9nwBPX6aSbhiLbaodRggyzbFWB6bE5oRhQaCBq+HxG8cQ8ZKIdc3LlRWLse2JR3i/GSPK/Ko
	SrWrf6GeHpjKFnlXlB8v43bfg+ECoXw9R6QSZUZwQeuDW2YZyagnfu+D2d7rUYlZtMlV2VJPFZP2B
	m75osXPhK7paq1gHZTsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQG3-00000004aaX-0zu9;
	Mon, 07 Dec 2026 04:23:23 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQFv-00000004aZW-2tpL
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 04:23:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796617393;
	bh=4undgCqriwwo46Zvz4jX+nAiYI3pV3sA/DHN9Atmh+U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=TWBGSX4eNRQ/1Aac3fn/geJHgzN1MBSONHwtVNvXuG3yPIdeNoMJ9uyYE4qZ/CdU6
	 NoD3Arh8StDZM1f0mgnPRbuhmu2NsPIJVAa/yKxM8H0UFe1aoVbPuBEdWgGMV1+u/8
	 ElR5aMX3bOx1sVcJeN6weEkN4lBEBTbHHm4gfyrqBYtONdIB/hkdkIP50B4rpJOjU8
	 mELnkW3yzoHJ8FF1BZwPEXgqjb/cBq5wQfJkwZAuG4U2dgN0XIUGv//7ltgVq+RjPV
	 HhohB0Nn4rb1ZgJkStGYcGdaMIk1NVprSMt0pqo07oV3BboWJmwwPkKmYmYkC7kcwK
	 1xgolaWQ2j+hQ==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 8810E611FA;
	Mon,  7 Dec 2026 12:23:11 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Joel Stanley <joel@jms.id.au>, Jacky Huang <jackyhuang@nvidia.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, Andrew Lunn <andrew@lunn.ch>, 
 devicetree@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 openbmc@lists.ozlabs.org
In-Reply-To: <cover.1795081735.git.jackyhuang@nvidia.com>
References: <cover.1795081735.git.jackyhuang@nvidia.com>
Subject: Re: [PATCH v4 0/2] ARM: dts: aspeed: Add NVIDIA MGX Vera C2 BMC
 support
Message-Id: <179661739145.3140003.16232196206215175150.b4-ty@b4>
Date: Mon, 07 Dec 2026 14:53:11 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_202316_427145_7B419401 
X-CRM114-Status: UNSURE (   8.06  )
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

On Thu, 19 Nov 2026 19:16:39 +0900, Jacky Huang wrote:
> NVIDIA MGX Vera C2 is a dual-socket, air-cooled 2U server reference
> platform based on NVIDIA Vera CPUs. It provides a reference design
> for partners to build and customize Vera-based servers using the
> MGX modular architecture.
> 
> This series adds the board compatible and device tree for the
> platform's AST2600 BMC.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


