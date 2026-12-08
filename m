Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06AA8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 07:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZOT5TRDZ;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Iy9ahHLN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qGftWPkq12HH136El3FQ6UHk46l/eq/JWsFLxCvyw5U=; b=ZOT5TRDZuBhMPk
	SVtJfm+nLK3T+ffyLZBF8vaWb0+pgVjuq3aWRuMwwmqP9E6+mU+zATbIMO2b8LGlkLzupDE0XoJ/b
	aHHxnY0U0vDhKN9mtIo4v7QLPLPbo7C/n0BjpCsahYcNppmX2Wa2//5RGkOttBB/SwYOQIEOhttNv
	LKa3r4CqOE4q3r5kKNSj4oq4C5itaohQE7gWnSxXfGPdbCmSDVGJV05HCswTFRMQ7ASfThLhbAdIc
	G7y16zlYOBjhhw/cU0A+ONyLx/wCBg29UyRuWTozEIhiVk7cxHfMZJ4yyRIzH+wit0qqtFwEhzhof
	sIWP0VZzLe3+VL88NmXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaq5Q-00000008RPP-2Pn5;
	Tue, 08 Dec 2026 07:58:08 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaq5N-00000008ROj-12js
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 07:58:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796716681;
	bh=qGftWPkq12HH136El3FQ6UHk46l/eq/JWsFLxCvyw5U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Iy9ahHLNZ7G1wi01vh2A/Mp+6A3LXONfTL7H2KBXNLMETGobRHGAvc5c5/TU8J/3T
	 Qm/+6YEw9wqX9O5wgiM339qYdyJ8dzzXc5F0G7ZsGcx5G9HKbqHrUwJ94mApgWwyqx
	 wrMkSaAXIf2PEaflt2oUm9muE6AZ8hhV+32VEcJFwHXB5pGtBbrRoVWToPqrZPaCUl
	 faaeE8tjgnqcH3Ky2iuJyYc/zrRVRZq2qZh9scnzQhfypI6UGLrIxGVvoyKpPPfGi/
	 ARzn7pKk3cVm+/uVitglWqeqXW4FiKgsE2Gh7A6HXfpnDJAYBw9V5txIweZBHyY4Tt
	 6o90tUB70I7cQ==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 4666D6062C;
	Tue,  8 Dec 2026 15:58:00 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Joel Stanley <joel@jms.id.au>, Jacky Huang <jackyhuang@nvidia.com>
Cc: devicetree@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 openbmc@lists.ozlabs.org, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>
In-Reply-To: <cover.1793179064.git.jackyhuang@nvidia.com>
References: <cover.1793179064.git.jackyhuang@nvidia.com>
Subject: Re: [PATCH v2 0/8] ARM: dts: aspeed: Move flash nodes out of
 aspeed-g6.dtsi
Message-Id: <179671668022.4095464.2128926326109610838.b4-ty@b4>
Date: Tue, 08 Dec 2026 18:28:00 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_235805_487013_2E6D6C36 
X-CRM114-Status: UNSURE (   7.01  )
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 29 Oct 2026 02:36:07 +0900, Jacky Huang wrote:
> Move SPI NOR flash descriptions out of aspeed-g6.dtsi. The disabled
> flash@* stubs there describe board population, not SoC IP.
> 
> Patches #1..#7 make each board or vendor common DTSI declare the
> flashes it uses, and keep status = "okay" so intermediate commits stay
> bisect-safe while the stubs still exist. Patch #8 removes the stubs.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


