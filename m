Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D82606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 04:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tfTF5LJ8;
	dkim=pass (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=VTr6Tg1G;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=iqqWwN40
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Date:Content-Transfer-Encoding:Message-ID:Subject:Cc:To:From:In-Reply-To:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:References:List-Unsubscribe-Post:
	List-Owner; bh=iQzmeqpNb/ZwCw5m1zJWdDpduhtFGHOr2Lpn1pTf3dM=; b=tfTF5LJ8ChvRFd
	Vk1Ng3OwDP3R0mCsJyJkRExDbeF8IzT0mITilvGFrFD0tCcIbL85tpZ6tYXC0ePARr6U+it5NHZUj
	cEvzGX1Jb9MBCAKQOh3zsDd7NfXAeNjtGufO6qVNn51OeQo0VK6VvgcKC296oHemqJYXCzLt5SLeD
	Et8NHrxGze4D+p/1zG3nUtkIbfc6WIJZe3oyECoF8dLlnQo25fFodIAsgDEYy8yYTMBVSJqYtqu5R
	P54mjTdwOgzDohjM1AsHVDXz2iepPlwJnLoQXoThoVqjbF8ALqLMa1mQNtHhitot9VOT/YSEiFAlB
	D/nXQU4RYRHQAFJ3VOFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3WK-0000000FhXu-1PNj;
	Thu, 17 Dec 2026 04:55:12 +0000
Received: from a11-136.smtp-out.amazonses.com ([54.240.11.136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3WG-0000000FhWz-2uCL;
	Thu, 17 Dec 2026 04:55:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1797483306;
	h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=6eMSGpEqWBSlwUYJRIMvYNEGeAr5o1FCwPHx+t18mzU=;
	b=VTr6Tg1GnKWTw4VEQudljwAvPDnvBDPk+6twzjdn49cQjuKVl+4GHwuGrMFs4RZP
	g65lCM8ui7xxdMyVdrCb3KG+POQeY3wfKUZh/R7IinujWZ+TBT5h68N5ifA6wax/dXm
	casF/TGvgTWG3ftyLIskLXor3IOkFuk1iNSj+crg=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797483306;
	h=In-Reply-To:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=6eMSGpEqWBSlwUYJRIMvYNEGeAr5o1FCwPHx+t18mzU=;
	b=iqqWwN40he5QdJZtZYiumaT9K3AtQnrEHzqmmjrd4WC8WFRKnnfDgR/ONTBOStOk
	ALfhPkYlkBnfvmTlfzQavG73smSvZN53IMTP170FYzaHkP+vV9e6QPG0aJ9ExHjqeXJ
	LY1HFWlpl+8DIfwXf0tWaHIDCuRnbVGmN6j7GXLc=
In-Reply-To: <20261216-unusual-revisit-2c76647bf789@spud>
X-Mailer: git-send-email 2.56.1.windows.2
From: Arthur Saylor <me@asailor.org>
To: Conor Dooley <conor@kernel.org>
Cc: heiko@sntech.de, devicetree@vger.kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, shawn.lin@rock-chips.com, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <010001a2825a9be3-8760b29f-adc1-418d-9ef7-7b4785cb38da-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 17 Dec 2026 04:55:05 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.17-54.240.11.136
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_205508_832028_10A2CBDE 
X-CRM114-Status: UNSURE (   5.53  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 07:05:01PM +0000, Conor Dooley wrote:
> Where does "NLnet" come from?

Hi Conor,

I took "NLnet" from the board's=
 existing firmware sources. The 2023
XiGuaPi V3 announcement [1] describes =
it as a DIY board and links to
the 6ang996/lede repository. The post is in =
Chinese, but the device
definition [2] lists the vendor and model =
separately:

    DEVICE_VENDOR :=3D NLnet
    DEVICE_MODEL :=3D XiGuaPi

The V3 DTS sets the model to "NLnet XiGuaPi Board V3" [3] and includes
rk3568-xgp.dts, which already uses "nlnet,xgp" [4]. Both iStoreOS [5]
and ImmortalWrt [6] also use "NLnet" for this board.

I couldn't verify a connection between this board and the company
you mentioned.

Thanks,
Arthur

[1] https://www.right.com.=
cn/forum/thread-8302811-1-1.html
[2] https://github.=
com/6ang996/lede/blob/b129f730b500f18ef590efc26e92b96cb2961edc/target/linux=
/rockchip/image/armv8.mk#L83-L96
[3] https://github.=
com/6ang996/lede/blob/b129f730b500f18ef590efc26e92b96cb2961edc/target/linux=
/rockchip/files/arch/arm64/boot/dts/rockchip/rk3568-xgp-v3.dts#L5-L11
[4] https://github.com/6ang996/lede/blob/b129f730b500f18ef590efc26e92b96cb2=
961edc/target/linux/rockchip/files/arch/arm64/boot/dts/rockchip/rk3568-xgp.=
dts#L8-L9
[5] https://github.com/istoreos/istoreos/blob/9ffafdf989aeedbd96e=
e220a59c323bd66a452e3/target/linux/rockchip/dts/rk3568/rk3568-xgp-v3.=
dts#L11
[6] https://github.com/immortalwrt/immortalwrt/blob/edf9154f6d2436d=
a3af2d66606044c3ed8401639/target/linux/rockchip/image/armv8.mk#L296-L302

