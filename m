Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5C5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 15:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nykDq9wk;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yghrcf6X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=euHO8h0b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=; b=nykDq9wk/DMyw6
	b0bM5KXwcGUwtwo58p6jqtliDl5iAUg+vOMkDbSGZ8g8jon3u2Xb3J9c/umGXm//O3mYFu+UNnJeX
	/suvHhGpj3WhJF+G2iVOBNyenVj+zjXpLJ9fIGriCZnvQ7XpUtGd5//dVh6zaK0hrhZ/ZlUSeFPUZ
	XRYCvVn6vaOmiG5vfYfb405uGP9LkBdGJ/UGwMxHvJtUNMCBzmI6o0mtZFxacKzUU27V/IXuAuOJh
	DGyBHFLgT5nfCxSXe/rIjRkZlCUtckIVc21nWugzS9O3MafurjufcqgNpmQoP/GOJsGrr0cgcqNy7
	LE4QKqF0NBDp8L7YSzUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUFO-0000000AzHd-2WMn;
	Tue, 15 Dec 2026 15:15:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUFL-0000000AzHH-1a4O
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 15:15:20 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1DMO3191778
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 15:15:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=; b=Yghrcf6XE/CTCyq/
	qmJLCQGMOHlDLlYFr7gw42XQJHv/DSyv6iT1wXt37lRuAFcioWgcKmJIZuaTZ/T/
	t8lwdPUELaNks1jS9mcru9z4V415xlB+Vd0c/yoDvxsyWlDIM2eY8smvzVf3YXSP
	Gh7TPXfWPmreZvAHI6W1NmOFPE+/m7/Ok528g3Kw8MSSicY6HL4E+5XUoPR22QTf
	Bu4Vg0+IlN/OUcwpsQtcYUJRTjhr1t7epdA3DGGHj8ca8oKk4Gxgah3rKM769vTz
	1RkpmfxKOIftupmt0uLeMwKP9BWpSgUf6JbDMFRG+4hB7dh/s8Va9zL1GHsN8MOs
	ukTNow==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e21rj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 15:15:17 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so1134490a91.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 07:15:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347717; cv=none;
        d=google.com; s=arc-20260327;
        b=q3d/0NsEqHE36ueKvlpRfYj1UA6D6wSLQJ/IwqbsgikZGZBGJTQVFcP/Mvu1ivpWxm
         AUcVlDOlQz7HH4VshwxySi7cOz+QXSrQOiR+lfS5EouYR+j/P3ff3Zzr2ioYlwl6vwC7
         R2FlKLntd0jGcdvQPkOlIGyVz6SK4liavBIC9G6bV54DdvFyRIxjSuvKWFXRnLeeSq5O
         f3FKlTTxuhgsg9IBR05lFYNI5hLLntdBhCUs109zMMtKl8MkmakE9eLGNGFk7vaXcT2C
         voi7SL2eF0IdGu/Z7sgyAIYbnDuv+/2ltWLh6Q0nkqKmcFf48H7viMVhGZb2hYU5Kl8O
         FNGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=;
        fh=24g+YbZQ+pCTMg5XCo42cYviLLPTFwc4eyAxP/w7o0I=;
        b=GdUb7+pvluQfqn3JNQpa6fw7iX8PtpLUZ8Afr1eBbphOp6C+fyWYVUKbt23iOk4HVp
         au+N/3KM/k4HokzBi9/VoXZikTpNlHACqSQoL9q7jgU7y0N+i6ynpfx5mM0v71n76Zbp
         81iBWtjYD2I4L2OF2HhoRvsuWaQ5r1y76FXbHCztz62WZ369RIDZmNbhghNPtI44tmui
         pgPXPubhgkjfMpYPMwB3C6cOX0t7qIxigOE2vUUN01gVILdA5GEAdcDHlEtV8D8sGrOf
         fEFU2vAPxWEubRv3QGZ7QiI7WT4vGx8BYVKW0B+/kAPZ/Ov+egT8wZDQG3GNfYIwid1S
         YS3Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347717; x=1797952517; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=;
        b=euHO8h0bfz4Lj3cT94zZshJlBFaIwVs/qebIrxwOvjvwI/TOlKQLx7iI2otbVwEOta
         nclRCvOKWiJAFxU7vhLL1avC85TcBce8jo4TALletne1nYlnghjZQiFZzDZyHz/kiZf1
         yBK80SyCkqRuFVpbdk6xDo3vQP+gaozLo4Bt9E3+mRlehzToVh/FLYxmRMebbZa6COmY
         Yj6A9sSTwdEY7JThFDQ4KcM4cxLuYn1Tbax86Foke8Gn+JF97PeiuUfZpI912kXK0s3w
         Rs6u5BPZfyKx7b5u7DTJZKfHOSQvocu4HbCfhWMf/O/R2axrznKs7QGuxXIZIbMZeDF/
         N/iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347717; x=1797952517;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=;
        b=lOusrzJB3SpJxVnMddOq8ca9ewqpgMho3Ww11uB47oVKgIDv9b6FnK6LypfR4TlIsa
         CK5XYojExwlVWCtlhnmYDZVD9XA3lcku00IXEowKv/qVXdODrIhwdVnRxx5uE0L/QHt8
         h/1lpF2Phn45adTW4C7tB/KHF+YjPPdjdGykNWd2wj3LLaNnjtO3fPkIw2YoVHv+v+ft
         qLlpoOHs8xtxdnwWl8IP7Sa8KKSF8p6Bop4sU3xD+0q+NBCw/m6vVCrn9YJUz3aaZVyO
         bw47fpkO/Iw+mDAM9ATPOn+sBUhCtaye/Gd5xfBJcyZDQr3z5rCic7Sq/CEuGNthugM6
         fuPA==
X-Forwarded-Encrypted: i=1; AL+hErGzrWnXW5vKFhxRO+cvV8Lk8FaLy+gZjg+NEDVZeP10zzTQ/s6dmtObL7sp0a01Dmy7fVbS2HlJuW+stguEld61@lists.infradead.org
X-Gm-Message-State: AB4q+uGmmxkHv9BAFCa+8oeSYbcNLhvifI1YmxH0EPx/oHH6JhQi04AG
	ZbxNQOBFokvA5IPXebmeuhe9aEBh9DeQe6W05q3IHOPxEhHHxe1xlUSEi5ZPWLmBruhUMpDDf/6
	WS3XigORTvIGiiLaSmtb+JrQm2f54dprVk89T2jAR963Kj6b8GvMte0T3HIEpI4WDE7MEqRAwSF
	UOqzkwaNLTZYt/m14qSDvyBgp2MWgiA0+QMscgMchK0ZAvETO9jW+w
X-Gm-Gg: AZFdTZddOCmrD68GEr7GhULP20iOMZgqwHcQ0tSJhMGR69NdGAqpcHDuyB1EIQgMpC2
	AEg/UCsMtYCmDJK0IJqb5HakB1gworzsFyY6k/VQNi51LPmKDzvnZFhC02TtRQC+OPwnl30YldR
	mqHtyLaxl3drhAAMuL72qD+ddNoDWd6huEn+MoTAhyu53ETSw/0jPQw7KlUtdVNGYhsyxp
X-Received: by 2002:a17:90b:3b4b:b0:3b5:cf2c:be6 with SMTP id 98e67ed59e1d1-3b8ea0305e5mr8446489a91.64.1797347716722;
        Tue, 15 Dec 2026 07:15:16 -0800 (PST)
X-Received: by 2002:a17:90b:3b4b:b0:3b5:cf2c:be6 with SMTP id
 98e67ed59e1d1-3b8ea0305e5mr8446453a91.64.1797347716237; Tue, 15 Dec 2026
 07:15:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208142201.19467-1-francesco@dolcini.it> <AS8PR04MB8820E6C86F3E51D20321F60490552@AS8PR04MB8820.eurprd04.prod.outlook.com>
 <20261209122313.GA73904@francesco-nb> <20261209124154.GB73904@francesco-nb>
 <AS8PR04MB882067CF6BCDD5F1E229909690542@AS8PR04MB8820.eurprd04.prod.outlook.com>
 <20261210105221.GA52368@francesco-nb>
In-Reply-To: <20261210105221.GA52368@francesco-nb>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:15:04 +0100
X-Gm-Features: Aa3M54qixYAbarkOvymotEZdB40pw5Ads7VIixYb3L8yYJ6frVEGooKB6eyLMi0
Message-ID: <CAPx+jO_c4m68kYAJASZq8mYiYLzpcLoxSgTHKPk8DcPSREukvg@mail.gmail.com>
Subject: Re: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400 bus
 width validation"
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Bough Chen <haibo.chen@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>,
        Ulf Hansson <ulfh@kernel.org>, Frank Li <frank.li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        "francesco.dolcini@toradex.com" <francesco.dolcini@toradex.com>,
        "linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>,
        "imx@lists.linux.dev" <imx@lists.linux.dev>, dl-S32 <S32@nxp.com>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "stable@vger.kernel.org" <stable@vger.kernel.org>,
        Luke Wang <ziniu.wang_1@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX0rtQXjUfKFBb
 Ibi52qQFiKG61VThMVH8UOzGn/eyrhiDGwKtMk+38GbSZpLGGenjxlsM4CO0yMzHZOaiqtEQJl1
 acTHAaV5VVXDgE5vc0NaM65mZNYUwr4=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b215985 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=72X6XYsr2L6ys7SOXK0A:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: iq_cu5gz6bop49LPpLUlv4FRHouQGpqM
X-Proofpoint-GUID: iq_cu5gz6bop49LPpLUlv4FRHouQGpqM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX3HxsN713nYL8
 oT+wXSlzobYTVOJUP07IxWSfKZgwcv4FZKQ3QgucB27FUJxmYO8b+eiQs4JJkINjMP6SNW5Y04u
 ANdn4Pq95qem75OSFlRwhSdo596G+BD3JMr1oeZ7em5+7uqMPX7ZGVtuwx1wwvxJjXkeaoDHLOP
 Jvg3RbblrqY4q431Q0rmDhOV+2fSMwWiGv9yPML0j6VVJDj9Q5fBM0QWMZoQWXlfc7lg0fJVMSM
 iiEKYV+ourkMUv2oIpypoOsCzR8qVS1e2PnZi+4ifzgzMnl5AGfCNXISAUe1IOPi60hnYgFZfjW
 baHkDpLTUh04cXtPVttfh5r/8Es8xAmv/gvRNQNJu5YE6tGp58YTvEpaJlAZ3RQqQt3/OxzVcTQ
 UdszfQH8QTsoboNH5nI56OEQdkaK8bY1Ukgc1HbFrIzSZAVPQ+Ty1MEkgu2sOCTxOrfY7NpXjVS
 me+0HxO5Z5+Ovs45ZOQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_071519_420154_29D56DD4 
X-CRM114-Status: GOOD (  18.75  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:52=E2=80=AFAM Francesco Dolcini <francesco@dolci=
ni.it> wrote:
>
> On Thu, Dec 10, 2026 at 09:11:31AM +0000, Bough Chen wrote:
> > > On Wed, Dec 09, 2026 at 01:23:13PM +0100, Francesco Dolcini wrote:
> > > > On Wed, Dec 09, 2026 at 03:34:33AM +0000, Bough Chen wrote:
> > > > I disagree with you.
> > >
> > > To add some context, this exact warning on this exact driver was alre=
ady fixed
> > > twice, both times with Fixes and Cc stable:
> > >
> > >   1ed5c3b22fc7 ("mmc: sdhci-esdhc-imx: Propagate ESDHC_FLAG_HS400* on=
ly
> > > on 8bit bus")
> > >   81dce1490e28 ("mmc: sdhci-esdhc-imx: make "no-mmc-hs400" works")
> > >
> > > Some previous comments on the topic from Ulf [2]
> >
> > How about change the dev_warn() to dev_info() in mmc_validate_host_caps=
()?
> > This will also benefit other drivers using mmc_validate_host_caps().

Yes, that should be fine by me.

>
> This is an option. Ulf is in copy and can comment. I already linked the
> old discussion on this exact same topic [1]
>
> Francesco
>
> [1] https://lore.kernel.org/all/CAPDyKFpYDSS04bbWC4AKv-O+tEwdeqWNWrENGo-j=
2nWOcaQWzw@mail.gmail.com/

Kind regards
Uffe

