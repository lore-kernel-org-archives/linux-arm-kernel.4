Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50263606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 16:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lrHl9PyG;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=EnLSCWQS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=vXlonQ8g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ts0o5TyrJBijVuX568WeL+buGjmtD1XnMr10IFlJzBA=; b=lrHl9PyGC6vnj9
	CZSdlyggsEohMbUHhx580S8g/yr81H9hv5j/asn/4oWd93xiDghUXaebZoA9aUrIfj7DRVv3lozap
	j0S+gNqZ3u+2P6HDm226S9dsawinr9dRpjnWC9jytW6YZFJANckRSy0KOC5xYyoeXs3YvcKtG3x2n
	H7Qi2tsRp1+HoMylTe/YJ4E0QQjwxTCnvKcnquqTsnW0/fN9y7d/VjJxH9Nnyy3rY5QH6HLrPDTbQ
	OdV1gQ3elgnuk6eK8NVCYYyuuw1syVmCHcX4rxbnu8lkAsvabfabwDDUwr+84eG+tII3+J8GrfHa0
	ihNYR1ZF3Y6X/GAMAupQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZA3F-0000000FL8P-1ysM;
	Thu, 03 Dec 2026 16:52:57 +0000
Received: from flow-a8-smtp.messagingengine.com ([103.168.172.143])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZA3A-0000000FL6T-1eCH
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 16:52:56 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id B945E138007C
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 11:52:50 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 03 Dec 2026 11:52:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796316763;
	 x=1796320363; bh=ts0o5TyrJBijVuX568WeL+buGjmtD1XnMr10IFlJzBA=; b=
	EnLSCWQSwZAE+DO6Ws2UrM3FNbv40eFmjGLqf98tmxerfR5+HHQ4OKNHC4ve2uaG
	oTzMBWMOQJunF9lSOIgcGdspOeoCPIR9kEuy5ku7gWiRU6voVACKMJiK0RRoqr4p
	K6CeJgD2FmZYjdkuJ0J5cDZqThhT4CkjifJxRuvE9VajVPBhuIY3cyogoj4VetIP
	hBzaHnKHu89ELnBiXfDJUDaw/FuFik1ahQfYkjB793KPyWDHvCiboq53KNNnsKDO
	z/7JCeonUrgncD9gqsveYwRhyfsiy2FsIqVOsMHgT9wKYRBK5HseqWySY4UHbkai
	8aCrnbXa59T2862XXqA32Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796316763; x=
	1796320363; bh=ts0o5TyrJBijVuX568WeL+buGjmtD1XnMr10IFlJzBA=; b=v
	XlonQ8gSAvVjFw1magjXlhswN4X0gJF6nQi9t0zuoz14XYYTzDYbaWBB2XQTkuFq
	HdDdKN2G2HbXkdJ1cf5LaUR3/J9avUFMRHZUaI+Pe3aljmOhFxwls6LOYyNd9HSW
	CbSchvZDZNHF04xbf/LUwbCwpwZZLzQ2C55d21jsc8jqkiIAzxCpZ9sDiGCY93x4
	uZ84S8DBlOpV3Zw0FCF/vj3eV8vTu1dizDxb5c66Ke32a8lhASWUPv6n3s+FQmmQ
	5/8qZvh0mhllnF7KJ6yW/CMy+tVlIfT981Z6lx3sedRp5kEPq7PuNOPgwWrEVA+7
	TH4p4tIyuS3OvXnHAJXIQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796316763; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:bAhtAtNAQCkZ1NRHvS25hI09s7E8T0iFXegilttAuzDOc8c
	bjvFj0lsPuIQub2Me94ZwozFuHHIWI21xXMUyf3EJ/mV5P+DlN12KzU+XwiF14Je
	sB1H2Olih5b3MmBb2qhALxj6oykGUWKNWeny5+EigYyCDCer2rYsu8Ywvs0kGaNC
	JSsDY8QENLXMDFZep1Jz6C50rSoWccUvV9wb7I9qLk1H2fkyDVBoVhIwhrWvTdQ5
	CIgll3OmITlefPh91nmbuucoumOrX+QXZO1jgplbw/TsNvp7Q6IU+B0YsHL+eYdm
	ecm3Pmev85cqXJf5Ja1Sw1jfhBes3eFysvzHHYA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:AIMNFGTctraCDECSS/N/FwJgB8JBqEVAcrz+5ZUUUUg=:sBBx2j4w0SbHmBZy0VtPXp6HNcTySQszWqBvYubR6no=;
X-ME-Sender: <xms:U54Razaq2QwYnlRMD5KjkinPcLHW_ZXfuRHpnD85cQGPmZIVlnwcxQ>
    <xme:U54Ra9PQ8KCdKUbMvPmTaLle1gobQGUQIPtlYza3vJbF9TMjdZ2wuCCPb8BwfV3Dw
    mq2x0gsQ9GFZhnMBjTuxvkrZX9zqDa2pTxW7rSvspG0cIiGZuKLIEy5>
X-ME-Proxy-Cause: dmFkZTEH7NCzc8dxVj5aI1tEGlRTxCqv9NdeSr8OJDZABVtxTddkHCZHOMW0ZuZxMtHGFr
    Oy+4Z9DmQLDNAGSq6oS4mG2kdEDvG40YYwtsrLlkfNL7glzZp50JrFKv+zEipwXzzBzwQX
    o6rKqy1HfVfGuBr/xSo0PTi67Bve+uETa0LxoFQyX9A8QqHK5PW3ibRV94a9cd2CwXmAiA
    eIXee+Inrnvrl9bElC7tD4QEeZBssU1mGAxhQa6plZYWIhiaq/9DRW06c12O9RhX+bqb73
    5idn4nlA+CrsJzLm9qnLh2GRMD9nKq0v+lAxtEbDxn2Ur/VpfL/nA5ubZLk+P3FUjkO4TN
    DXGPYJMNpRh+sz+EsqtcoWiXGoE2xTL5UY7CyK95H9dU5s49E3/5pbPG77e6m0tV5+6cCG
    ipcjKzaMRLx1BRp44IIcHk9viO2gum5Rk1UyKZpmS75cTn/l7O/MbhvuPMuIY4quhxGUr8
    p7ep3el3OHI1AZIM1XqO+ZX0/aUUcg9EeyjrR+f7y4FANf0PPKBF1xcXcOFqwFPJhy1WXs
    efbvN0zRniyTbABjgvhmvvDn8B0fr89m/0MYSrdj7AtFnKt7YNHrNwq+l6Bl4+8b2suA7C
    cdC+9nbPaPvxVppZSXdq22izNIK7xCRg6txTW8JXWq3aCiAp/1xuJWFBeRXQ
X-ME-Proxy: <xmx:V54Ra7BlopKpSA9OWqY5ZAauZf5wMzD2FiUr7RMGk4LfiVF0KEDqTw>
    <xmx:V54Rayu_5PEwFeg5Gu6hLjSc2Xuu_ccdIWZBTR-N5KG2x6lz58U7cA>
    <xmx:V54Ra3DxhOxT5yxZc8RSmNfCpxBdS3MBhCn00GhaTNf0l4jBPOxF5w>
    <xmx:V54Ra3LwEFWx2Kn9zo988Y8oz-1m3T6FUsYkjzdFk6Qql_6-kn8iMw>
    <xmx:W54Ra3ribcRfMmDwKBC1RL9cacrNROS9wqKse6ApeNrTNp7BLZbLTfOE>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id A5172F8009C; Thu,  3 Dec 2026 11:52:35 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AKN9Nm8pr6Uk
Date: Thu, 03 Dec 2026 17:52:15 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Ulf Hansson" <ulfh@kernel.org>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 "Sudeep Holla" <sudeep.holla@kernel.org>,
 "Laurent Pinchart" <laurent.pinchart+renesas@ideasonboard.com>,
 "Vinod Koul" <vkoul@kernel.org>,
 "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 "Marek Vasut" <marek.vasut+renesas@mailbox.org>,
 "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>,
 "Kevin Hilman" <khilman@baylibre.com>,
 "Philipp Zabel" <p.zabel@pengutronix.de>,
 "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>,
 =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 "Paul Elder" <paul.elder+renesas@ideasonboard.com>,
 "Cristian Marussi" <cristian.marussi@arm.com>
Message-Id: <49bf6352-311b-47ac-bdbe-18785a5e7c8e@app.fastmail.com>
In-Reply-To: <aw_55_fD-XbwhzjA@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <c4947487-7e17-4ef5-a782-8772b2d090ec@app.fastmail.com>
 <aw_55_fD-XbwhzjA@ninjato>
Subject: Re: [PATCH v7 00/14] R-Car X5H Ironhide CPG/MDLC SCMI remapping support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_085253_153645_BF738EAA 
X-CRM114-Status: GOOD (  17.97  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026, at 11:58, Wolfram Sang wrote:
>> > Dependencies and merge strategy:
>> >   - A targets the renesas-clk tree,
>> >   - C depends on B, so both target the pmdomain tree,
>> >   - D depends on A, B, C, and out-of-tree SCMI quirks, so needs to be
>> >     postponed.
>> 
>> Are you happy to take patches 6-13 through the pmdomain tree?
>> Thanks a lot!
>
> Agreed, these patches are good-to-go from my side as well!

FTR, I have queued patches 1-5 in renesas-clk for v7.5 (with a few
more r8a78000_cpg_-prefixes added where it made sense).

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds

