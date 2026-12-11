Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634FF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uTxxYcNy;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=VwJM75T4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=T2M2RRKU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/S0TCvbFwNEqxYv3Lnvrtqs+MksDveLUSIc3nMrYRXE=; b=uTxxYcNyRc4IayoK99PXeL0Ejp
	SMdyiPKDb7+6aUFFf5dEV2ZtW0BJ3nre0NM9VlCgG50cADMKrvMap5xG6EAvi+aCb4BiP2bmtLut9
	gOs4LLaNqoiTrtRgzhmE29ywD0LjVuSe+USAxy46C7mxOIZaZRTKUWX6g6qnsnv7C/GIsxrSe6hkj
	oGt+869E04NLFsOIFwpFkBhvwLaJBLTJkass+Q/pJk4t/JZNrWUTOpA6shYkE1c49odX7JONeiY9y
	fNpSh5UROaQg460hNVGg+W18puYafgc0/jAs2I65z4t9E03sSjNrLd3p64pJZ3r9agtmGOpfeyjus
	vPM8sgig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0hW-00000000oDB-3u09;
	Fri, 11 Dec 2026 13:30:18 +0000
Received: from flow-b8-smtp.messagingengine.com ([202.12.124.143])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0hT-00000000oCZ-2fmO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:30:17 +0000
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailflow.stl.internal (Postfix) with ESMTP id 71D681301386
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:30:14 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Fri, 11 Dec 2026 08:30:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796995814;
	 x=1796999414; bh=/S0TCvbFwNEqxYv3Lnvrtqs+MksDveLUSIc3nMrYRXE=; b=
	VwJM75T4JhdFYJc4MCYp5p2fm2F4YO/RqJu+X4CHC0oWYyP1+kHrQ7dozga80O+S
	/8uqmtPgcdLjhbWv3wyfOLKlOF0d2Q9mWaMa3CllI4UBd2Jd9rpxbJgyENcF22c2
	WABoW26slitEhAmn87BVSfDh16Vvv2Kid2S7DD46zsimyx8UntxFAmWBYaOroEpL
	PwjtL9GITpJxHJQMcjyJDEU8rsPxy+jPKeYKTA7SIEYAv6YIIIEabFP+Se1z1Dyg
	Mt6BAfYiLpU31AakaUrzrrfJySy9+BHgG66K2NURypot/iAqev0jF0goFpZiykXY
	7tTYuKzp3hHWXlV5Z513+g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796995814; x=
	1796999414; bh=/S0TCvbFwNEqxYv3Lnvrtqs+MksDveLUSIc3nMrYRXE=; b=T
	2M2RRKUzOhidL3q0HG8uRcbDHeqTh7Z11tpeDBuuPZWAdkkYDiLmXSkfWQjwiQl2
	BeNbR2oPQfVDyxdWs1IRc4pzq+A7dBlishUabSIqNZZpbvOrueypxjbvm4GJIkRw
	v7PenpSxhDg7v9un4GPqQRRS5h269SPfc20jdY/3aR3HsUdpX0kbexx/pbAEdRIZ
	xiAkDxy8eIiPc5pKm5pAOZD6zkasnk9vZ4bC1IgtEUnvWibSW2v6xLUoIitntf4s
	8UvKh5bppxtZxmn87zDRqw51ZdwvRmASDa6rpLCL5yLe7Z62sSqfJh7eesui+QbZ
	0FVBJY+K/OHk1TMVhGCHQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796995814; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:WCEGdNLuGRZOFzJ7Qjq1jG8YZyoFQQP/RXFTag9M7zhGTAX
	SxkXTEzjLOKypCb9Xwp/8eriijK2S7NEP82ySGJsl6QJu2kWs3UXmRExoNQ8q6Ge
	tyJ+/gkiaWtCeF13Hhs8+ZEP5jLMnXJL0T0UC/KItdoPnyEM1nhCyL5wEkMQsKki
	8VeB5Y8qCSRpJb0TCOz7QLppKlfr9Eku1EfBDLZZ6+w/SY73XZc042YK0yHlTuuZ
	WsQQkMFv4Ra6/BxET9hBI6KC7YWbqFd2KD2hPgNe3fLM88ld7LSIr0BkOgrT3h9x
	FsMoOKYgSSzUmf8Wq2/0I3ojVpT7LF5LecrYeiw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:T/bPMYcQ3aXOcS7W5gh990nV7H08ivt8bZqIaAyzMpc=:/S0TCvbFwNEqxYv3Lnvrtqs+MksDveLUSIc3nMrYRXE=;
X-ME-Sender: <xms:5fobawgQ6E3cq2cenEUoCFmvaSYyyX0xEMUDVyjJ0TP9Hv3A_b4-QQ>
    <xme:5foba_iiA8cZ0RjNef5vdJasVZEhOwMG1FKR4OwaNyRr7ZrQx29urbx-RwPQAMIIy
    YYBwF4_hUKvNCUkDKNmIDc_YMdJoV7D8LYP59t55CEURDIWwNUFOU6A>
X-ME-Received: <xmr:5foba2E-gebLb_pg6p2hWJsPaq4-p4N5-tluFYB8I0MQAe9skNsS7zEahg_SWGMR2png>
X-ME-Proxy-Cause: dmFkZTGJqWmwYT1wh0KjFaIcHnC8jpOBdeLt6WOrSbfjwyyEzNIcvlb7fmYhhBT5YXNdwe
    nxcSwgBaUTDx74ViEO0lwbkeFK3iDGgGCgPIqPH5VH+lgsJJFjg2E5Cyb8rpy5tknsqm5o
    34kLygX1PZZcLlfbDF3d9i99sZ8sCkfY0Cu8fJ7r13SIlwa0SaBKXCNxuQpUl+i5cCnnhL
    qoS75MzFH4I+l/K1bt6KXiHLGOkTp1DI/pc3q7iowNQtvKQVMWEF/dTs/Nm0rDdwY22rSz
    S8bQctnziMG7KneyMMQwoIPDhWSClPQDtNExQxgsJmBXySuoPm20mzH/2Oe7RW3i21qLXo
    ZL0UzFdQiTASQnavJBj1FhrJP8YWTBc0oO8NmkSzNSHfsMn/Q3EZ3WoJpI/HDSlYHzAAjM
    V9l3zHnWKEAFXfbjosZb05BbhtWsXPSZgTkYZXm61NAW/1pAcPjL8B6iH5hlS6/35tjoRi
    BrH03UVVs6r4o6pwsDN1AwGI4vMf6KOxADd7t1cG3Ko1RlanvVvEDeuEZO3DazePqk2TnB
    MiGQVW5kJwDOQ+jlBD7kH+/jUrDUeUiLhTx5of0kGi4ChGLGjjbkERYtMOKaF+/FnkTKM4
    CW/h0UzmOEhQgpuE4Ia6qWxLJcceJ+JMo+Zu8v947o+eV5DB8+8LsBnfojWw
X-ME-Proxy: <xmx:5foba0ABKfB8ZBvyu35z0nBwAxNtq_2mIB393e03bz65egc7BYN0VQ>
    <xmx:5foba0Drgjk8VBOz-K9zxXQnXSDPaBgRmGDLOm0SOriLCcJEyL9gWA>
    <xmx:5foba6Od3xg_ImT8nLPNEBXu51rUolXt6l41_hluDdWDrwxAwd6yRA>
    <xmx:5fobawPekfLjhV1kudyvkitlcZK4fpXOSjZJi2IImtiuHu-wGhoOxg>
    <xmx:5fobaxXkYnQ49_XQj0lg1I0QuFQlRuYESXngGllY-CluMiWdByDScjHj>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 08:30:08 -0500 (EST)
From: Evan Zane <evan.zean@fastmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 	arnd@arndb.de, linux@armlinux.org.uk, robh@kernel.org, krzk+dt@kernel.org,
 	conor+dt@kernel.org, alexandre.belloni@bootlin.com, fustini@kernel.org,
 	soc@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/3] ARM: Add initial support for the Novatek NA51089 SoC
Date: Fri, 11 Dec 2026 21:30:00 +0800
Message-ID: <179699580055.5214.13823005782707062693@fastmail.com>
In-Reply-To: <CAD++jLn335W23mGW9J=qj70TomSf2m7dY8oJsby1qxd=Q0WEiA@mail.gmail.com>
References: <cover.1796227386.git.evan.zean@fastmail.com>
 <CAD++jLn335W23mGW9J=qj70TomSf2m7dY8oJsby1qxd=Q0WEiA@mail.gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_053015_856943_9FAB8E02 
X-CRM114-Status: UNSURE (   5.99  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

The latest revision of this series is v3. I posted it on December 3
using the NT9856x family name in the subject.

https://lore.kernel.org/r/cover.1796311961.git.evan.zean@fastmail.com

Best regards,
Evan

