Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B51606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 06:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3LMFfoF7;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=a4KoZCHD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Date:Cc:To:From:Subject:Message-ID:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TsGRCRQvKUVSPH9oYMPeJOZUKz4TzQ0tm0YGa7v2keo=; b=3LMFfoF76+USKtKnw5NmA2ghno
	oURoYpusoUWiJdE/aFIqLhub25bXTETQkXIp0UmTdYQKiLHntb1PYIEG0De1qhEgJSLRWQflmxuj9
	U9HVrz8UD0LHyZwYOImD+y6IvCntA3PF55NW5CuAHENcnIPIOcUHHX6wpqEs+9Amdg0TI5bdx1asW
	PpOZfoNuYoQTAPGQlvlOPLFALQLVTltFX6zdqciikYO6479/lfFKjGm2M1eUDmG6XwcpoDl6DJl2M
	r+AqPwObKkWjXqBmiXO5p5k9Jq4+q+nq5ePAFlPvH2HrnYPwZU8IncYMKHS0QWTNXvU3uJeaMWI9R
	2itpwPWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGxl-00000002c6d-1nQq;
	Sat, 12 Dec 2026 06:52:09 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGxi-00000002c69-1Jug
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 06:52:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797058324;
	bh=TsGRCRQvKUVSPH9oYMPeJOZUKz4TzQ0tm0YGa7v2keo=;
	h=Subject:From:To:Cc:Date;
	b=a4KoZCHDDekjUMqkTIrqlVBRqUJIi1vcNgGAPoghosDMWY4AZ/fd4idIJveG4EooV
	 Aunp4elIMS0LTgVA/mixAyWvrGQ82zFvEdcN7qZIRzu2WiVHc7bplH9+sTuWAsPOo3
	 i8y83xaDIuvmTHzE2wu2qGxobrJmaHzhAcfelkEr3I1x9Lc3xHEMET3na2faEUdTlt
	 3UHDFbo0aOPwXCeA/SaEBXJFBqyCBrPXPspid1hC/6PAS+LypIqLijzHFYKH1/YOWv
	 KqPp98dz6u3lxO9GTVsb1rq1+X1YFKlAcrRtJgNwAmvksAsGBmEtyveD7rA4MvhIGs
	 /qGrwpwPR56zw==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id CD1B860866;
	Sat, 12 Dec 2026 14:52:03 +0800 (AWST)
Message-ID: <08cf881529c9edc4797efac85cc5f627b7894ef1.camel@codeconstruct.com.au>
Subject: [GIT PULL] aspeed: First batch of driver changes for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc <soc@lists.linux.dev>
Cc: linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 17:22:03 +1030
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_225206_570627_F53D5379 
X-CRM114-Status: UNSURE (   6.04  )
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

A small one this time for the ASPEED SoC drivers.

Please pull.

Andrew

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/aspeed=
-7.5-drivers-0

for you to fetch changes up to d44af30861244de025488fc7f56f54b6006caffd:

  soc: aspeed: lpc-snoop: Switch to __nonnull_args() macro (2026-12-08 17:2=
1:12 +1030)

----------------------------------------------------------------
aspeed: First batch of driver changes for v7.5

Just the one tidy-up, adopting the __nonnull_args() macro in the
lpc-snoop driver.

----------------------------------------------------------------
Dmitry Ilvokhin (1):
      soc: aspeed: lpc-snoop: Switch to __nonnull_args() macro

 drivers/soc/aspeed/aspeed-lpc-snoop.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

