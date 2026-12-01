Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5F2606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R8W4XJPr;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=btyH4qoj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9Ez+vEpSBhHPq3MnQLYYV+aQey+APGfyob9Sz6H3gmU=; b=R8W4XJPrn6aTfo
	4uaONUVEh75+n8SX6WpR9ph0UV54KXtFTSytkwXbqU0XRVND1keAHWiVwRed0wB9Lz/6C0c4/Kx9Q
	feHhO4mabym2nbaHJWOoXRLajndAFZ5Ssu+7KvjrdH8tNuhGxt6chQwXify9ROGMKsZT8ab+dX5WE
	IWObKCbm5SkEdc2GVE16q+U4YDolvKIGhFnF/Kfwwk1OMHqzO4ro4g1iDeuWUXaI/LBsUWkUUS5CP
	x70hNjWK7ZthcB+6ppwh/rYh08N4UuAfQAaqfQW1h6E4TgwRltZi3Xz4MBmLmYQs6I/moWm1xeJKx
	9+xSBcWzycNCrtiKz3+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKvR-00000007KrP-0tkh;
	Tue, 01 Dec 2026 10:17:29 +0000
Received: from mail-10630.protonmail.ch ([79.135.106.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKvN-00000007KqR-2Pc8
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:17:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796120242; x=1796379442;
	bh=9Ez+vEpSBhHPq3MnQLYYV+aQey+APGfyob9Sz6H3gmU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=btyH4qojZYC5SWQAWY8wWVoovcG+13JHXo6VPXzQcIzuxz4fTRi86I8+i63CeclF8
	 C+jTG49PF1bpMk8T/cDDewyR1ktH6HtSK/WK/RDSvpabpDShqiQ6qi+7pU8KpkkB88
	 6x2tDpE7TY1snxa7A9MzBGxpHyvUyadpR6PdXqFUxghnYkTNbGVRRKEHRFesa+cqKi
	 8l9I9pvGpyk42OiIFDGj9CRt4k5NTTc/rZETP0dFaz7Xn0JBke7Wd/kehXEzTL+nxN
	 iKUTc8kHoh2MFRsfHmO0kAkTeNsEA909SZO5YtHDBbu7YzBGpSJXmZaFpftKB5JVXD
	 pDShybSDn7giw==
Date: Tue, 01 Dec 2026 10:17:16 +0000
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Andrew-CT Chen <andrew-ct.chen@mediatek.com>, Lala Lin <lala.lin@mediatek.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH v6 3/4] nvmem: mtk-efuse: add CPU speedbin post-processing
Message-ID: <L7ZNnCtV6zRxG4eKA_HlHddjF7s1Qwk_hpaAB9lM3Kx03u72KyiZhUQQ5F0lSscEH5lAH9EZDx-zG6lbXJf8row03PzRiuwGdh-_ff14mF8=@protonmail.com>
In-Reply-To: <20261123-6572-nvmem-v6-3-7ba710b15657@protonmail.com>
References: <20261123-6572-nvmem-v6-0-7ba710b15657@protonmail.com> <20261123-6572-nvmem-v6-3-7ba710b15657@protonmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 8bfff950fe5a970cf2409abb99a9df65296b58a0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_021727_145111_8DBD4634 
X-CRM114-Status: UNSURE (   4.64  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

Could you please take a look at this patch?
We'd like to get this merged, because (almost) every mobile SoC has more
than one CPU speedbin. I will also respin cpufreq series soon.

Thanks,
Roman

