Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 252C8606A335
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QE33ntGa;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=e6sxDK18;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TpbkssFk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gMQALmJC6ayQ6m2rK+5M7EJ3ibDwd9+AdUKxpuMfXe0=; b=QE33ntGaHwGvvn
	UkEROR3+cUseHkTyh/4Wipp9PIzPvBnIbX1njLU204f5uTYgLBoT/tmmwesP4N12MaGpbvZblFyP9
	6JXyPmsVFFedw1D2VNmoeBhZtZKn+yZhTuYq+hJUZ3BzeFMw3fszrVLS/Ldjaoy7mAUWVvEgBA7RP
	5mU8XMKFc6ZO6yZxu8G6VUWmWzRTjUd5LEgMr9wNV6JErk2Yx9QZCQCyjSuWxHRdhb+BCjpsOqryr
	zqb0ScjdhOOExES7iM5VrCkwCundvIyTA06i2DdoRwB9RN1QXRkbz8Kiz9vQYGTkrDg8IMHFmfWDT
	QBa8Ja74RUxZSq4DbIRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbi9L-0000000G9ug-2xBl;
	Thu, 10 Dec 2026 17:41:47 +0000
Received: from fout-b5-smtp.messagingengine.com ([202.12.124.148])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbi9I-0000000G9u2-2yNM
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:41:46 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 22E701D00171
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:41:43 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Thu, 10 Dec 2026 12:41:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796924494;
	 x=1797010894; bh=gMQALmJC6ayQ6m2rK+5M7EJ3ibDwd9+AdUKxpuMfXe0=; b=
	e6sxDK18K+fQlkl9KfMQcDEppBWOqFvaAi2O3kkwOTkXjyeoJvYEcRY3tlzW2R22
	pXk8hBPBnYkOh82++W0kPTceHgXsXUM4tGm6RCM1jzjA7EMJbQeCnvs6GMGfWCQK
	DAZBJyuCaG/oy20LRnZkFu4EC0iWbR6M4kl7wRuMWnv7eQE+6lts8l6LP80DGort
	Ygh3HmK4sJLPGt8qvDOTbZVGXK++4AMySZEwFz9kHEFwknZsDWmY/kb8OzKrUIT/
	zu/RfRr7OMRUgbbbrvBjsWkwBmpHjen1rVpCo9+eClDgQyr28Sf1EaiO0PHEL6Yb
	+rxCKO5MDry/aEOh+Z01bw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796924494; x=
	1797010894; bh=gMQALmJC6ayQ6m2rK+5M7EJ3ibDwd9+AdUKxpuMfXe0=; b=T
	pbkssFk8m6hxWQVqB7xwiXqqQwUZYvl78mRGw0/m8+FOzP+Cjn/eaPdiVlMv+EVC
	mncN8oE1uf/LPNCfQ/aw9lGL/90RF+QJWQwsazMapnjdgbrxsnP7qccqqW7T8HZ6
	yCfXXJj7J08OXvksaQUsEr04ed834R+I3hVV3L/F2UKrBDnlA/X6XdqlZI0ddIQ0
	7F59X4tkfyHSO3SpVCT5AtUsaZpoIcsga777dyZKNOPy+cXa7SgvU33vlD3wmUzz
	9gjmKMvMTyAoOgJb73Po8JhY3u1PE+CIv+uph0Tzwf1O6UNrL844AG5RzzwQ2p3o
	n99gOeMUByLOCi2f15jTw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796924494; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:JjWd3dEvMt3VAtaIkUQQ8eYX1pT+9Dyc6h4IrUQw2V2T0NV
	Brds2NNiHWUeAUwrwS1mKZKjmVt2n8f2ajXCNexcfSnnyymWkSbE/QEovKnQBRPM
	UArrdjzmUfi6Y1ozWVyB5wBz7E5+PF5yWK9k/+hoWzkF3rxvsSTh33Krvy/UKj+S
	idbBuH9mnLDaGF8fLFEZp/+ysiR2y67lsAcCwnmS8mKGNupKrXVeaRshwry6e5WL
	rDTbrjmD6E2NQQge+qkJTZYb4DEpruzCQAqZqUAn7U7xjtfo3f0YTAxKhxxwGenC
	qhgIj4Jp2Mxz1citIpePeHw8vntbIqRGcJ3P04Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:n7wOwGq41KvuJei9x0mJ0+MLyzqDkhbwgdinrB+DuKY=:OJA+HmLxFtXFO11L4a43Om4FMtjyL9qmNPyla35O4LI=;
X-ME-Sender: <xms:SeQaa8rOnMsaGNeK8BP6hBIvkkxAC5ynvZA7nizS53ygLtu3oEw7BQ>
    <xme:SeQaa9dbVD2l6xOSCn2Wy9PLWSzxW__2bxgpABD2t4HWwCEziSx8IoFuhQVzGnLZI
    nzpcQyx-PGTk1yi9aJYzwz23unb8XxGw8f8ZbfPMvXy8euhm_dcB-68>
X-ME-Proxy-Cause: dmFkZTGR6kZ7v1YOTNd3i+VJoZ1bewD/OVk/y6h+zADjDEpYJEYqW7mjjGismmiImkurTS
    GDavRvoCYC/NyicnGyvTDzJNbSFhzWIN0Qe+mjzGquovsvnRGGFwF72TVZ7hhph+Ei5PhZ
    xxIKU06Gn3u3uABcO/8tk3wC1caNTr3xXPi5agCTHRhA91MhT4f/3WBZ7YcASsAWXhgNQl
    0fB0/esLDNyKB/n9u2q4es54ThIa32X/ezGCWaF9H8+1irGMsjE3AwfQz4XX5HUfHHTB1S
    1CS7j1i8kZtuWQw6Bbq5wULUWB+amGyEmfwKSVXTrgGw1M4Nul+HmybkJiUvz3mBFVAQHH
    gOsV573l0PXXEF5J179cGTo4/hTwyiE3id93imweL0t4GGUrw8Z0kvpsNUpslf2GjOCb9Y
    8BYdzIeQllLmpdHjnLzEiHjj4YthCKHEAssuPiFCk+L9juwSJGBUR6bb4XeHBm/l9s2K3u
    BNNm9Mdz8XCygBTW3e4BaLJjJqib1rWre6SmaSikAZjE8J1W6+6wxCGIuWkLg9UzCRRRwk
    nqS/XxYlDxB5wmz9SLJglS6F3ZSeeGWB4HPwVc10HwLjWosI0utMfQF3JY7ubIt6iD+1/R
    VPIosvTrMNgPwVNl/e3gIycwvGDv/brrD7xH1G8v2Rr6KITte+CfPhiTq8VQ
X-ME-Proxy: <xmx:TOQaa3BLpzfjIT5bA1qKCpocLrKYhmEMOq_Js_bRwglAzARz_ufcXA>
    <xmx:TOQaa4OX583tIEzyXTAaCt-7v9tCldzdbTlmiaVOUhF4BnUO1OBE0A>
    <xmx:TOQaa5PnPhGwBhg6ZhkFCvJiJl769kocBIXxKm_5Or7Sp7_RiEfGsw>
    <xmx:TOQaa0tHg24gfwzSoN578zefZjFz8YnhRFqhXjYRSzzzuBjw1CNA7Q>
    <xmx:TuQaax9TqKKQoW-D-MCqUwIh4aiSxWznTO7eTK5JvTmwXKIxwwZgD390>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C351C32A009C; Thu, 10 Dec 2026 12:41:29 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AxCIM4loqCzg
Date: Thu, 10 Dec 2026 18:40:08 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Robin Murphy" <robin.murphy@arm.com>,
 "Sven Schnelle" <svens@linux.ibm.com>, "Marc Zyngier" <maz@kernel.org>,
 "Mark Rutland" <mark.rutland@arm.com>, "Joerg Roedel" <joro@8bytes.org>,
 "Will Deacon" <will@kernel.org>
Cc: "Catalin Marinas" <catalin.marinas@arm.com>,
 "Sudeep Holla" <sudeep.holla@kernel.org>, "Ard Biesheuvel" <ardb@kernel.org>,
 linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 "Christian Borntraeger" <borntraeger@linux.ibm.com>,
 "Hendrik Brueckner" <brueckner@linux.ibm.com>,
 "Ulrich Weigand" <Ulrich.Weigand@de.ibm.com>, linux-s390@vger.kernel.org
Message-Id: <53949b15-1a97-4612-8d6a-c2084c736733@app.fastmail.com>
In-Reply-To: <15fbf9a0-b6ca-46f8-aabb-49bd06494244@arm.com>
References: <20261210144240.351272-1-svens@linux.ibm.com>
 <20261210144240.351272-4-svens@linux.ibm.com>
 <15fbf9a0-b6ca-46f8-aabb-49bd06494244@arm.com>
Subject: Re: [PATCH v2 3/3] drivers: firmware: add ARM on s390 accelerator driver
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_094145_040109_78908F72 
X-CRM114-Status: UNSURE (   9.31  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026, at 17:12, Robin Murphy wrote:
> On 2026-12-10 2:42 pm, Sven Schnelle wrote:
>
> As far as the rest of the driver goes, the lack of any kind of 
> synchronisation is rather disconcerting. What prevents TTBR0_EL1 going 
> out-of-context while the accelerator is... accelerating? Certainly not 
> SVA, that's for sure.

The st64bv0 instruction in this case is safe because it is executed
synchronously and there are no background memory accesses once the
instruction is completed.

It is SVA in the sense that there is actual hardware using the
process page table to access its memory transparently, but it is
different from PCI SVA in the way it gets there, in particular
not using ATS or SMMU.

      Arnd

