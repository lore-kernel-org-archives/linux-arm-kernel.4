Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33ED606A338
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4iADRVWE;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=diL0wXvA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0pD/PF7w2aczt0K4X5vQx8RWa38p3rtKkSLkCwjHXlM=; b=4iADRVWEKeRM0q
	4gLTJomxWgYt+PeMxOw745fJXlPivPnAvsUX+vYabc+FfYF82b7YbbbkzFZ3/MxThy9NE21VO6uJ9
	OYMQd7eZMzTTuxso1l4eDTtVp5c06LeUpXYexBX6EXx7N9ajG3wZrnK3lBy9L+rEZqccK4Dtps6Fd
	e5uaU6giHRun7YhYi+/2E9obgfB46uwXWNQZDFWluX98ngJRNVVIsFrJvEuCm0UrUi5Q/Ur1MsJTX
	AnlqymXs0XIo4kpBt+oBwvFbCmqbOSVSwwD6dzn0ZQ8/4AWtCFamtMAIP3R7/CgSuL+EGN+s9CKl7
	4L+xs8r8ArvOmLWa+GRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6Bm-00000005eHp-25Nq;
	Mon, 30 Nov 2026 18:33:23 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69L-00000005cUj-11mP;
	Mon, 30 Nov 2026 18:30:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063449;
	bh=OrORXCAESSNybHGqkc0JvK40bHsTrwpOl88CDJg2wN8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=diL0wXvAxYnpxTDaO+YVPecnfEd+T2RQZxEO0lywr2BvBaDpf//4Q7E88gBfZfm2m
	 jEBoZ+WiW2n2GS19YLK2zL8MLDWYYypRCOOmObkgb2QKRkXfK9X1AEHqDH6Q5hWeCF
	 yJRzYlSzwDd4I0lX1D4Hjt6eBd2sg8WNpBp0wLBiphQ61wV5qLxhEXgFTJBVlO5Wzu
	 1FhAk3juePHJehXrb6iaBu8SX2UU0DippAj6+OtP94XuVbKB4CDf3d5+pVbXJxpthH
	 J5y7MWB2qmt1fLvR68VjcErcXBb+ikr/LlykLD/636b9m7Qpfp0JTWEy9OG74Pt+X6
	 O/cTxrC8wokCg==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 062E317E12EB;
	Mon, 30 Nov 2026 19:30:46 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Igor Velkov <iav@iav.lv>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] media: rkvdec: Do not keep the clocks enabled from probe
Date: Mon, 30 Nov 2026 13:29:38 -0500
Message-ID: <179606297701.348956.13811482124364500509.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261030-rkvdec-runtime-pm-clocks-v2-1-8ff510a231de@iav.lv>
References: <20261030-rkvdec-runtime-pm-clocks-v2-1-8ff510a231de@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103051_468819_A53423FF 
X-CRM114-Status: GOOD (  13.75  )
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


On Fri, 30 Oct 2026 18:02:04 +0000, Igor Velkov wrote:
> Since commit 6a846f7d72c7 ("media: rkvdec: Enable all clocks without
> naming them") the clocks are fetched with devm_clk_bulk_get_all_enabled(),
> which keeps them enabled from probe until unbind. rkvdec_runtime_suspend()
> disables them on top of that, so their enable count never drops to zero
> and the clock gates stay open while the decoder is idle.
> 
> On RK3399 this also breaks restore from hibernation when the boot kernel
> has not enabled these clocks, for example with rkvdec built as a module:
> the gates are closed when the restored kernel takes over, while it still
> counts the clocks as enabled. Powering on the vdu power domain then finds
> the count at 1 and leaves the gates closed, and the first QoS register
> write of the domain never returns.
> 
> [...]

Applied, thanks!

[1/1] media: rkvdec: Do not keep the clocks enabled from probe
      commit: 3c51e909f29f03ef409e2a914f75da87938062ab

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

