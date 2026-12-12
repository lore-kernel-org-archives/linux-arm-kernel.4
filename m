Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178A3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 07:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W1nByPIO;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=UZVhb8Wf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Date:Cc:To:From:Subject:Message-ID:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=z/dqgtosMv0XrjkuIdkBD+g81+62v/g97kQtm8xDDmU=; b=W1nByPIOfUt0yf9tEHhYXpxtHC
	C9wk67jTB6w5Ru82BwZeQnp+BRG6Hl6IIxgMGDiZgMaL88RpfThylMidbYjDuTiGL7f5fZeIjLhHe
	syFfXaO9k+hfWrr2nyuqwTplpJkNCXkGr3u2l4z2BdRtI06e/gfGlinFI0bRy8jkrdYyw3lk6cJqz
	0pB6+8fotPmpXbiziQqxHuhd4+k5okSSNbkI9xH/nRkvsXiYCBuKTQb5Rj2qqkS2HD7JdBvu892ou
	5TU6wgGh2O27LXWq68OV5r8Vms2W4LBEaMGqsnyjZtJhMNgnqE91iWdZLe8YsPtPn/8Yhd0A2ZBdN
	q7dfqOsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcHHO-00000002cmM-0wW7;
	Sat, 12 Dec 2026 07:12:26 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcHHI-00000002clp-13rH
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 07:12:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797059535;
	bh=z/dqgtosMv0XrjkuIdkBD+g81+62v/g97kQtm8xDDmU=;
	h=Subject:From:To:Cc:Date;
	b=UZVhb8WfO4VgE3WSo79brZwXgJQJqk/lz/JVjdAceJEY6VxUP/dJclsWKQdmMI70i
	 bH9ZLcLUFAYu+8ejK/0TGooHBfVqy/cjmL+e4horwduxAerg2+wWVixm8cKp+6Nj5f
	 GBkX45diLzyKJWeVVLR8trKiCAXQMn/2RsAatmnXUfp8YC7pk4xLCf73ZHtUaAPEFy
	 /3avkBasM68v3vINYVswuBequsAqwyZuyxexG9tLGzU1dS8//hk2/pk+BPLbjUZPnA
	 Vz8ubEq2OkEGAgcCEoXv8Gl/yQu+bTeWaU7JQRxpH7/ijyUFCu21K3X8ljmBu3Mkp7
	 75qr7VKZVbHFw==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id B2C0160866;
	Sat, 12 Dec 2026 15:12:13 +0800 (AWST)
Message-ID: <ee005aecde9266f9887b5d85c176bef268c42e6f.camel@codeconstruct.com.au>
Subject: [GIT PULL] aspeed: Update MAINTAINERS for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 17:42:12 +1030
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_231221_934188_1D669D5E 
X-CRM114-Status: UNSURE (   4.74  )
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello SoC maintainers,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/aspeed=
-7.5-maintainers-0

for you to fetch changes up to 1c1c86e60e6e9fee39cac99f302e5b3f113ef6d3:

  MAINTAINERS: add Tan Siewert as reviewer for ARM/ASPEED (2026-11-11 12:24=
:47 +1030)

----------------------------------------------------------------
aspeed: Update MAINTAINERS for v7.5

Add Tan Siewert as a reviewer for ASPEED patches.

----------------------------------------------------------------
Tan Siewert (1):
      MAINTAINERS: add Tan Siewert as reviewer for ARM/ASPEED

 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

