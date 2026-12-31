Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46EDB606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 17:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LfWGH1NQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvJF4d3Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:
	Content-Transfer-Encoding:Cc:Date:In-Reply-To:From:Subject:Mime-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BV2Z7LtYPs/3NVpVV74k5mguGOE2H40OVwit8vElBHY=; b=LfWGH1NQzkaakR
	33P+Cl2IcFxHCyYRV5hPzo5MZ5h4rMAarnC8qarLvKDIXkfdV9DfvkVWljuA/oOhX2rDMup+U1TWH
	OaGG5IWHBidUDV/bqOKPte4zGO9/0ybb7vSPESw53JAM8BvRzxDkRaTN0UFdblR1XHYtqqA4wdmvW
	G16s2XuJ5Tg5nXV9gPplaXc6rY+yWDiTSDGn5z2nt+SYEfmyN8c1lNByn6BUREDbBNmr6Lz9NhN8e
	5E06orN3M9HRGnJYP1n1uoHibXe9efxmYheMvhhhyVy8DRgGjRzZHsDT0lCuMz3mli312E2xKZ1rh
	IxtVqeCa4KHuPfurgfew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJWL-00000000KVR-184R;
	Thu, 31 Dec 2026 17:00:57 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJWJ-00000000KUc-0k5R
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 17:00:56 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so51331105e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 09:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798736453; x=1799341253; darn=lists.infradead.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BV2Z7LtYPs/3NVpVV74k5mguGOE2H40OVwit8vElBHY=;
        b=bvJF4d3YVVeGnaygq4dDl/cHPsfx8l6F/nxNQQFiFep1qhsj1Y+QPndatQ8DjAvCv8
         j8dsHp18ISHYMbtjK8rYD8YptEFUAGlhMiDa+/mEPCVCJ7uLSDHbWyHpr2WTs+9i+acg
         LzPMI6SjjSecBNFmBz3vU63vJ6U3YjoHrfdbFLLfG7P5C91XYqxcCGtnfH2q/Kph8myG
         xVJCRmB9Ai5NbKNnd5nwmWONAZyeeveQWtmh5XEpy/SERGstx1W6ElkbWY9/D8YMU2pO
         Tz4vGcCGDY98sjNTt7tUAfHUK5KqQpfH2nWpba2oZt94Jb+FBKSmOx30SfYajmKGocTP
         EIuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736453; x=1799341253;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BV2Z7LtYPs/3NVpVV74k5mguGOE2H40OVwit8vElBHY=;
        b=SMmhGSrC/hbyERqxWRxSWLUlKDDo6ri89luy+k5JSztCkEwy1+56vMwDkZCL/XocHM
         3gLw6Mtn6R42RsM8Iir6hWSjATnLufHwyLB9QvvR/kHx8nzTcwjCTawM9Buy4MPXcjCv
         O4IQQkNEln8hwyLhj7C8oxxF8Cko/051upaII2Sp6+3NvEG3zoeRuEWJ+M5DFf4Bh8eW
         ZiRS6TmrlcadmL9EpedfrO74vFTnJnSDreMo7iLV8Td+ado5QB0Ijqj8yIkMI7MNQCvI
         qIuR/ysdq1HZbG4e4u+BSmftAde2e7tBtyFT+ekwxjRt6NOEbJkWi7vRcS+D875l54pt
         Lm+A==
X-Forwarded-Encrypted: i=1; AL+hErF2yvS20Kids1G4K+C0zc37TkOscWKTlbIXOpVuWtCl+9xf+Bd+8pUeiDLZJxqoQ4SRR8rXaqE7LXQLqp2c72BC@lists.infradead.org
X-Gm-Message-State: AB4q+uFMX1xK8xiRe4wYEoUv3Key8qcjyoGNGzgt0nkzpwdLOjHoaBVc
	DaExAaPVd+RQQdIcezVL85wp0i62m3Foe/lwztlem1ffQF7iVrZPjOs=
X-Gm-Gg: AZFdTZfXzvOlKDMMUIV38MOakKKeJBv0TYDgxFq6R+Q2QsIT7wGszvjx95MTNM+76lv
	CPMoUeM1VQp+UxKdbg702NKnJEeQdlcxM76DRyf0d4KHnV6ZFU56WtGfH/eRVKuKYmmvq1HJq7K
	n78hhPjFbVm/kPfxyntD0pLZljHWua3VmulfHAVFyRGYWgnlMM9GNzWEo8jhILwotu5fVoah3DF
	U+V3TnATxfuU7CtYOsj+bcV9VG22FjJCs2awmRr8aADCEq3DkmmFcahMFpcxaWMmEQNoSIDe4cS
	ey1hgFvnJELHY3P+JsHAw70AxfHavcWqxRH/ZhynFMweQxE5JpFRrmNWlJ2rZocjlULIzXOmcgN
	8/S9F6H7LQUbqb3QMA/UbcFAgC3ykIUmD2IkC95kBOTj7oEWnd1H7PI3C4K8KkNhdO9/Zo+c3v6
	6FLoOpRq1UmQ02g8rWryS2zxvtd8xoIP0LmpWvTC4+Co40Jc0nnpEfU6JvrYBMsWhq08I/lO2Qo
	FwCCeBpzFo3UWq582u1vtebhCmGQJd4LZIfe5g9hv8efRJU99rLFMvD8jUMWJ6lc6U2CyiM33MZ
	L9n8bQPUeMgzXF6W7KfyimOpBy91YiooKMdu+lXWVeDmdriqUrJ+tgBaAbXImWLz53gEFtNWGfL
	DIDSIy808GHIFyS4sGzZM6WJ0k5XQVo0=
X-Received: by 2002:a05:600c:4e89:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdcf8cc990mr496935795e9.20.1798736452759;
        Thu, 31 Dec 2026 09:00:52 -0800 (PST)
Received: from smtpclient.apple ([151.57.14.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm57236723f8f.51.2026.12.31.09.00.50
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 31 Dec 2026 09:00:52 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] media: rkvdec: Do not keep the clocks enabled from
 probe
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <20261230-062009-re-ef6aebf6@iav.lv>
Date: Thu, 31 Dec 2026 18:00:39 +0100
Cc: Jiaxing Hu <gahing@gahingwoo.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Detlev Casanova <detlev.casanova@collabora.com>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Hans Verkuil <hverkuil+cisco@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>,
 Diederik de Haas <diederik@cknow-tech.com>,
 Jonas Karlman <jonas@kwiboo.se>,
 linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <2AA04ED1-75C6-4187-B18A-AB8F6245384C@gmail.com>
References: <20261030-rkvdec-runtime-pm-clocks-v2-1-8ff510a231de@iav.lv>
 <179606297701.348956.13811482124364500509.b4-ty@collabora.com>
 <20261230041724.3140293-1-gahing@gahingwoo.com>
 <20261230-062009-re-ef6aebf6@iav.lv>
To: Igor Velkov <iav@iav.lv>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_090055_226104_B3A54557 
X-CRM114-Status: GOOD (  17.54  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

You're right, I missed that path. If the committed state has scrambling =
or FRL, the reconnect already does the modeset, so my hunk isn't needed =
for the case I described.
The only gap I still see is a mode that runs on TMDS at 340 MHz or less, =
without scrambling. drm_connector_hdmi_sync_scdc() returns early there. =
If the new sink supports FRL and its max TMDS clock is below that rate, =
the next commit with the same mode switches the config to FRL without a =
modeset. This is again from reading the code, and I don't know of a =
display like that, so it probably belongs with your theoretical cases.
I can test the next version on my ROCK 5B+ with an LG C1.

Happy new year!

Sav

> Il giorno 30 dic 2026, alle ore 05:26, Igor Velkov <iav@iav.lv> ha =
scritto:
>=20
> On Wed, Dec 30, 2026 at 17:17 +1300, Jiaxing Hu wrote:
>> The patch itself is fine, but it uncovers a missing clock: vdec_mmu =
in
>> rk3576.dtsi also needs ACLK_RKVDEC_ROOT_BAK.
>=20
> Thanks for tracking this down. Please send the DTS and binding change, =
and
> mark the DTS part for stable too.
>=20
>> Since this is marked for stable,
>> could you hold it until that is in, or keep the clocks on from probe =
for
>> the RK3576?
>=20
> Holding it is fine with me: it should not reach a release or stable =
before
> the DTS change.
>=20
> Igor


