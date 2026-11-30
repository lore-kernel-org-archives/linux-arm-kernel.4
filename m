Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C535B606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g0DabMgS;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=El/HFbCH;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=kkJS4xLd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ayiAvK4mDkVomCzhzbU4uFah8JsKXH0F0yB01TRxNCo=; b=g0DabMgSeO2dXJ
	GBd/ZYYOzoG9R207ivbjv3QgWPdft/rx8nkspLhODCSYPy8ZYsEWfcneyyNIWuM2JiYGoZ93LKwd4
	lGcGbDwPuOvUqB4BrR8uIXconyS99XHsJgklwJr2WrT5T0ha4hh7n2RsuwsRRzf2UtWkGbQxYIpCn
	H6dymvweB6+7aPvMFhUyp0R9VvTlOJoNyV2+/sMUdRBPoT1gX9SjS3xDj6/q3UdVwPD+0D2E+TFMt
	Ks9xgPev640xXYHDExPoBs2CXiYB1AZOF4GYpfkD7CSLLYrmFEDK3tCI3YhKdXGAVZcvGnHFvuOmp
	3huWoWJAuOFAbzkIAnkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1H5-00000004gMs-0N1e;
	Mon, 30 Nov 2026 13:18:31 +0000
Received: from flow-a5-smtp.messagingengine.com ([103.168.172.140])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1H2-00000004gLC-2BjD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:18:30 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id CCC9A1380DF5
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 08:18:23 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 08:18:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796044696;
	 x=1796048296; bh=ayiAvK4mDkVomCzhzbU4uFah8JsKXH0F0yB01TRxNCo=; b=
	El/HFbCHBStYjoIxsYSqjAm2DRqUdff7lbggR4v5woXj72WUQYBQ5BOMOC5hRNXw
	Q6sYQUI/UFCJ+H0cnNw4B2PZEg0guilMzqCEtepVyIyf8WkYsryNz8BnCOZsWGrC
	GwGuEYSng4A1jXrv+y7bIL5whycZorHy+8ucQVXqrWIclD1uCYehY5S4XhKmySiT
	6HcdC3x54igh0hy6Oi4dpml0oiYxCn5bm0v88hdlqa4oobdIKV25T5jvsO8e0R/r
	cclUUpgALperLh0LZoFgdY8EZm756cgfeHMRj/uUgiU63iRXsOs7KkmGF+EMCuQr
	QlNJPz4uz5UjwFToQKOfPQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796044696; x=
	1796048296; bh=ayiAvK4mDkVomCzhzbU4uFah8JsKXH0F0yB01TRxNCo=; b=k
	kJS4xLdr/4AO3ktxOusNHy1r2gy/P8bsFNIi9E+d/Lkl6vtIhHqHaYWY9WB6wX4b
	uJHz5ECiTshw4MaSQfMfWqFG6lXWzkL6AXm2obmODoajq0Y4C6PmrxYrm+K6lcBM
	QP7Un365a1YIRvZx5oGNEGtDqh0c+5b+FtYbqk2KfG8wVRd5j1DnJSc/f//orHAy
	sYYNuCDSZAH/ohdATBXMC8m5WvclxUvLbwn54mP5oJ/JsN+crwedI4jCCe9EHQRL
	4JmZ7KnKKyMJtvzZyj/NTRIm677Gw8O2g+OLCtGj2XZd0lD0aaDHyRutRriUeiUF
	rWakpa/adCpsFzdA5CUmg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796044696; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:lc+HA+yD97lEoRJDBgJWdXWGageARpeRq/B/WwYNIFokOLB
	cAiCIbO8CWZ0qVELx2Wgp+Tm1bPpZoJgGZeTy3ufEA9EUkobvtwzhtGjD/5S40js
	XMbsi4177SNTT5uNnXowA57/NBtuYQDv0kPxbzAvYXNNe+D0VKOsXnYtQIAZT0qV
	jmVXLzs0lReJzuamNNfBpQEmi4rSDOWMEInG0c7Z5JQOIBDKRcCzfE+k9HiIdocu
	xAN0xrtiXZyE0xDtjpkrg8cnaZkUyXxhotSAPUmKQv1LgF+dKhnfBIt4wtXeJoSe
	JQun6q11g0yFg4qKEUZvurbr7GK+R7qOruMWMTw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:RsFCI7gB0X/3wlEYRkmiwGJsVL/JXaYS62UwDMv6fBs=:uqfIV6FmDwGDhgeNgp+ZNFF8Jq4dvmuDjGLTRVMTRoc=;
X-ME-Sender: <xms:j3cNa-a9MVSB04nX2KJCfJsK1dgoSdHWkuE3Pa1Hs_YL1jMfpJVa_g>
    <xme:j3cNa8NSYen1AEupfi1bnDYz2MlALGmftWO1b4Rl9WaPJ77t8gpwBAFS8UcLfWi0Q
    SJIdePiTM3yhBinqjn2DOCZ23TBAY7MznIxw4pdcUJ34k_VkbyMhxM>
X-ME-Proxy-Cause: dmFkZTE1ptT1vCWkD6j/GPA26Rmob9wGdb4wf1iwFIzIvuMLR53pZ9a+V86DrWM3mmuUNG
    aajbQKEfADw4yIp+lXgBJv5OfVqxbUIxks34PL07nNC0ihRxDLVrqpCsPiSQg+zoRExxIk
    CmJ6VZROy7DpOYmHw3DWqmxs70aio6fgxEa3/lyWqFe9BdQIliqdZ5wEQXvUs5ItME323Y
    ABuHQl9ebe8KUGRsS8wLdHU5djpUJBJdbLlYOKirfUJvz3c3y/usu4oUHZ2EaO01zHnaGV
    nJTm3meIOyMnZJrEW2AiYJz0X1EGzt3nUyj/FfrMV5JTuw9CM+0TEtzImyDySxsmNq+/FF
    yD5wshxeakasxS/6qgWnuuJNAO9iHp0BmkrbOz0S9fFTKEP6+xmV8zIrXpRch7Q1ngty/o
    p87s7SOtZtiZqFmFzChPo+EilHjYSJ0Z7NbbSsvEi/dYykwyJmhl7r0d2mkqcFSZfIDpm0
    Y/dBOBy+i9qbVfu5KGpvAV5cIxFrEeGRqYqrj5rWYtHkJhtvz5deord3D64r4p4BYwRf+i
    9tULeAjxe0vzEpPhTkaavml+gzWIIusjWRF9Z4Ie/xkM7u7hvI4Px2UDr4wcKISqRICeJq
    aqjDuyHiFMnSdkzEJuxIzqiL7v5TLyeI/gxK8fVx2oQsxoOuAey3fe75wEGA
X-ME-Proxy: <xmx:k3cNa2CILgsvcLkxjx-ojFdYvgOB5b9n5O4tSWyLY22-LTj-0EWARg>
    <xmx:k3cNaxuk-caU9m6oVK2QlvcsGNJwPKj8AdnsB0F9GYyuww2tApNA1w>
    <xmx:k3cNa6ALWpl23L4VdlYi10JSDJqHLEVGVZcom21YNnbslra10aTeEQ>
    <xmx:k3cNa-I2lCVC08rPn5V2STxlGL_-q1WDAJxvSOi-nmj5ui7Jgr_iiA>
    <xmx:mHcNa-rpxbFtALPxAIOrncQz_1X4GekwTs5hmVZl4UfuU0t5S6to1EJh>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 5C63AF8009C; Mon, 30 Nov 2026 08:18:07 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AKN9Nm8pr6Uk
Date: Mon, 30 Nov 2026 14:17:47 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>, "Ulf Hansson" <ulfh@kernel.org>,
 "Philipp Zabel" <p.zabel@pengutronix.de>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 "Marek Vasut" <marek.vasut+renesas@mailbox.org>,
 "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>,
 "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>,
 "Kevin Hilman" <khilman@baylibre.com>, "Vinod Koul" <vkoul@kernel.org>,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>,
 "Laurent Pinchart" <laurent.pinchart+renesas@ideasonboard.com>,
 "Paul Elder" <paul.elder+renesas@ideasonboard.com>,
 =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 "Sudeep Holla" <sudeep.holla@kernel.org>,
 "Cristian Marussi" <cristian.marussi@arm.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Message-Id: <79b8e073-293f-47d7-9bba-7525c2881669@app.fastmail.com>
In-Reply-To: <cover.1796043912.git.geert+renesas@glider.be>
References: <cover.1796043912.git.geert+renesas@glider.be>
Subject: Re: [PATCH v7 00/14] R-Car X5H Ironhide CPG/MDLC SCMI remapping support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_051828_846230_D157C88B 
X-CRM114-Status: GOOD (  14.48  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026, at 14:12, Geert Uytterhoeven wrote:
>> https://lore.kernel.org/cover.1781171705.git.geert+renesas@glider.be
> [12] topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-v6 branch of

-v7, ofc.

>      
> https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds

