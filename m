Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126A8606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 02:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sb13sDNv;
	dkim=pass (2048-bit key) header.d=kernelriot.com header.i=@kernelriot.com header.a=rsa-sha256 header.s=kr2026 header.b=n98EtUYB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A9x6V//DeVOP1Lpfo1ZMTkeDV20gmBc8TCyTn9aTGZk=; b=sb13sDNvzD8JZg
	55xxIGTkhuV3/uWtg5dY4ft1hoysU//y+Qpdz+GQbWqWWTOmTDYhp+5GyqagJu/C2RgYDoa9jL+Rp
	lqQn/iZEWTisTJWiKRw1kiIlPEFgz7gDODW3esX+GYpUZwA1wI2qmoLfogzopoxfDIoArcfcpCdwE
	xbYvaM0MA7I7ar01NjU9KXIRs7Ph4JpNU4cvgthhXhl/++SIvvhPiMy0zPlrJf++OcShLyAEEOpUT
	+b/ASoVds55gDsmc11I/JZUraXizB1cMuYlfMTGrH1gO0h8CcwK10i6xuH23h4ZOFy7XnBcgH45o+
	/y9BuoXCT3n7AzKXwVGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZqe-00000009wA9-0oVT;
	Wed, 02 Dec 2026 02:13:32 +0000
Received: from mail.kernelriot.com ([74.208.142.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZqc-00000009w9c-1F4E
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 02:13:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernelriot.com;
	s=kr2026; t=1796177608;
	bh=A9x6V//DeVOP1Lpfo1ZMTkeDV20gmBc8TCyTn9aTGZk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:From;
	b=n98EtUYB8t7E8qF9dt6NkuHRXMNY98lDIr4/Sij3Dck1l+q4eqdVVSkZJ239HqlCl
	 O1oEHEKO2eYeMFlNJmE6aWNNlBRbaMfPN/JLDR7oaETynhMwyHoNw/Z2oFrcNF05d+
	 UGcqGonP+C7JMy+TkfQzOC94ubwkOk0b+3GxlJLLYzKscsnl25WX+9SqAdPeAzyCde
	 G2Ddpy+ev3Xg3gQ75Z+xEnKURWKBR6Bp/OCKTz2/yvXqAnhL5Fqe4TCMLWjLmhnrwQ
	 HGnUTjzQOSdkGKZOiylneZZvAQwcm4pXzyxrIEvW/TiBLIaKTYElX/83GCEcoofkIf
	 9Ut4j5RpmsH9A==
Received: by mail.kernelriot.com (Postfix, from userid 995)
	id 7F31981A57; Wed,  2 Dec 2026 02:13:28 +0000 (UTC)
From: Magnus Leatti <magnusleatti@kernelriot.com>
To: netdev-bot+sashiko@kernel.org
Cc: Yao Zi <me@ziyao.cc>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Sai Krishna <saikrishnag@marvell.com>,
	Giuseppe Nespolino <g.nespolino@gmail.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3 1/2] net: stmmac: dwmac-motorcomm: remove the device at shutdown
Date: Tue,  1 Dec 2026 23:12:59 -0300
Message-ID: <20261202021259.2025141-1-magnusleatti@kernelriot.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179612030127.3146.1025291153395765710@kernel.org>
References: <20261130101700.1715598-2-magnusleatti@kernelriot.com> <179612030127.3146.1025291153395765710@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_181330_381819_385BB206 
X-CRM114-Status: UNSURE (   9.24  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 10:18:21AM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can stmmac_dvr_remove() now run twice for the same bound device?

Same question as on v2, and the code is the same, so same answer [1].
The failed power-off is one more way to get a .remove *after*
.shutdown. It doesn't change anything.

> [Severity: Low]
> The patch carries a Fixes: tag. Could the commit message say what
> user-visible symptom it fixes?

Yao asked for the tag on v2 [2].

[1] https://lore.kernel.org/netdev/20261124130610.3254004-1-magnusleatti@kernelriot.com/
[2] https://lore.kernel.org/netdev/awcOrnah0sKdqqSn@pie/

Magnus

