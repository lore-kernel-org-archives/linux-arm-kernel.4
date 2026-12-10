Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64187606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EJ/aLGVs;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9rTi16e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LpLSUSB4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bsT56CJCAq5x1o3mCJjHm6qRtIO5Qx2KcVmKKYGi28Y=; b=EJ/aLGVsaCAXgs
	w4SBVCEHQScYqdKRElI7fUjsiir49rpURUJCOTHblAsX0g/ssBXNaPzt7pon0FeT3jCfrs8Idb9qS
	q+Ylr+xy/MyuSTEkgLvt4vVuGimHed7uyh4a1gnAvu1gt9AeJdkCSkyFlhdS9m+w27pU+WGl09Nnm
	8DYLkg1//jT+hHDS17UBGrWrHrp4pqJXIFtMoXVzXGeiOekTgIx9M0OBvDGGqNbfN4fSm5crjxnXJ
	Va+NQvOxzO7OXTq9k8678W9OQdFV2bZ8Y6IsQUvhLEfdpCs1QIzoirGJuR3xUpO+OEhrq2jJ+6E+x
	/ZrtnYlySbuYxcVMnUbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRJ-0000000GCtf-3QVM;
	Thu, 10 Dec 2026 18:00:21 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRH-0000000GCsZ-3A9h
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:00:20 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD6Bte3749601
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bsT56CJCAq5x1o3mCJjHm6qRtIO5Qx2KcVmKKYGi28Y=; b=C9rTi16eBPfU7j7c
	L4em95VemySCiRA0OUR50TFpKax7jzkwzeKvijz3t1hMBp29A4bQ/FkqGsAdlOT3
	YmaH/Za/+8UuL3Uh6sJC15juEKAjVgAH1+zdTCBNJL1am7u4i/OizUreMPSoTekr
	6i9XIFbyc4fF71Dbl4/VB//oWCZVhfU87WGyVeYQP+zUmXEJGPx1I1ecAZV/BYJo
	QOqB97hwSJQ58mhH4HBrmhZRgb3a0pD2/CR3bTeugH0qJ25TFMysD0ogU7u5tZIu
	4uvUgtm+xC9Cq2+wJIuDod0bwk1hJTgVQ5LOb0q/UStQ0vi7iwcZlJAEhBI8OFvq
	uXqqLw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnpjtxw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 18:00:18 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so42408a91.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:00:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925618; cv=none;
        d=google.com; s=arc-20260327;
        b=i+uVSrrktzG+XZQJhAMQeRzM/7d7wFvTDacTJXm7ORzMrvRa956CYNa3opyhVfaCm+
         d+01/ZYrpxb+QaIwelz02H2ienPMxDPckpA5HOVbBL8ESuOwiKOwjwTWiVhOmJ2i6AOI
         M5K0/cxk09+4stwhU9A3+c0sez55NAbrrpbzzpfgHDKxOrawxx+/HiNnVBCsergCeZM7
         gyAwKvusg4R0FgWZmtdjHZGgdFunfeldDlsLwNqyBAwjlcfTkgWuMQ5Fmc845/Lcapz1
         dC1X3C1Bwbk1YYOtr5H28HEzH7nH6d9+rCZqOIeXTXaL9r9uwzN5uHLvMJBxmG6gwIfD
         sNsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bsT56CJCAq5x1o3mCJjHm6qRtIO5Qx2KcVmKKYGi28Y=;
        fh=y7Bgu59mEVOb5exWd+unyc3RsdNGGb2QLf9nmA6hUgI=;
        b=B7H6NWcFVYqnuLgTnDgRwGyVxdwSVuoHNxgvOq5uMEdZSuGKpyiVsnUYs8e68nYyd5
         hUSszbuHEqe+cLk+Vc6zziixCOxlylyVXYDaTVISfvOyvga1zlOAIQqJuQftlyJfCLgp
         7f/KF9Qof5gXfuI7MqG0UMbaRajFjovZSEzk4ZMZMAywOv+a5Pn3VwJu14ib1pHqcLFG
         z8SPo1gkvkwEOsWfS1PpwiDbESQM99teMx82IIM40OKDyMvfwVa8ygBfYY1ntC6EYdBq
         romDIQSLS4ppCmP5tup3OAljGxM4tjMdVDOd1ITRyaMJ/PtdyQkGVgstiJb0pwStvDAX
         fk8g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925618; x=1797530418; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bsT56CJCAq5x1o3mCJjHm6qRtIO5Qx2KcVmKKYGi28Y=;
        b=LpLSUSB4YOjucG8GiyuPF4TXwEvc0L9N1iXTv3SgV6qeSjvVseSzF3+UxAe5RLy/U5
         A4VyDtVH2+5F9MXY6XLGGZNFyw0KkFCxJf1LaDCkqKfrUoC9Wv9Vs9kx9zr11JVcqeCj
         WCtjsUnrALuEl2H+tZ8H1AmbIxrvEKcsTsYnjOx6I9USqtL8XQLWhlpDCI6EHOKrPQYb
         /HoyxKvcryTc9Juir87VZh5oI772d9TUBffmAx8a3AAg66I6tZ1V1jvcPYAtaS1qt6to
         +Vyau/ze7pl/iH3LFuoWrkT5Fm1IH77KZEFJ0QevwfzG1akSxkg7gAiQ5kTBuSuUWjqR
         nQkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925618; x=1797530418;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bsT56CJCAq5x1o3mCJjHm6qRtIO5Qx2KcVmKKYGi28Y=;
        b=XLO9yFT3LhZiuL9LBIl20LDHH+XOmMm2ng4Ngzre2vQRqwGZh6ZXW8Pn3rcmG21OPO
         hTYMKh7gp8bgqh06jm+afyq+phR59fup9eQ7c+/LsAZFQ7mtVp/87lZ067ySUWUdsjxB
         YvZnht8RVDwHRWk5f9Q30tmkL/3df5bTbu9QMA/YZuYxEwrTal1cuvjou54njbqjTKQy
         JyfRmQxVuqe6W5U+dOuSqt37BcGKxzxIrCIxWjGs4qEm6F07ORfh1sN23OPjTtNvSD7v
         +2RoQFOwLvNmwktWaYIjsDdsjuxy4+zv6MpfnEOR97LaIuySfCYv+VXW8y4zeWlDLsEQ
         V3Kw==
X-Forwarded-Encrypted: i=1; AL+hErFoQ8VwVuvqZeoX8rQe3yFOq3KIiZN/kprBjLxiH7JpOOc8KYgRxQlO2xIB9SGGnUk7VvbG8ot82d/Y8F3+v+KW@lists.infradead.org
X-Gm-Message-State: AB4q+uEQDaMAof1Fms3vo4iHjmMX4vSTem9FEep1D5OBGmUCH8Y2SL81
	yrOLuGuQf/axLfilICwqRlZmZ8S1AfYxEhYnD+iseh759xRdHqI0PjpWDq/z5cD4xlQQIySQe7l
	nqey94+YZvZcPbgARyEiFhxcqa8JTbm8Di3C09nwEQoFyfEavcPcw3OonV3e5daXmyUZIrtlNiN
	cpFqA91GhWnTfBNqu28wFD318euBWQ2fZ5V18ekRa3ZKDBdKap+HFW
X-Gm-Gg: AZFdTZdNcCvgmMy1cqpi2HoZR5XjDVnxyuvoIkQHhb1iEyK05VsbWmjTuuruRepwN5K
	YHRwhBPdgXO472OQ89rbBs77gWqoiUSRkl5HC0WJqzdwcJAb+XuaggF+qgRyRh2i4LbccjbkkvY
	5t631ONcTKuZhDdiBmPFA0S0zybzbfFRC+cc7hCb2Im8q1tb9bAATHbOgF7Q==
X-Received: by 2002:a17:90a:1c0f:b0:3b8:7038:f234 with SMTP id 98e67ed59e1d1-3b87038f5a3mr4412736a91.2.1796925617044;
        Thu, 10 Dec 2026 10:00:17 -0800 (PST)
X-Received: by 2002:a17:90a:1c0f:b0:3b8:7038:f234 with SMTP id
 98e67ed59e1d1-3b87038f5a3mr4412716a91.2.1796925616531; Thu, 10 Dec 2026
 10:00:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261122205136.138173-1-dario.binacchi@amarulasolutions.com>
 <CAPx+jO9kioaEq14zdqVRp--eqvwS87MG7j6Ztg30Xs91wdOEHw@mail.gmail.com> <CABGWkvqv3HEL+=-bd7XkWvW=05JjNmK7sZqt5vMtyPD-iUXYug@mail.gmail.com>
In-Reply-To: <CABGWkvqv3HEL+=-bd7XkWvW=05JjNmK7sZqt5vMtyPD-iUXYug@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:05 +0100
X-Gm-Features: Aa3M54pqED9IBN8istJre9AkXezpCxOPWt2xpJGXu4e5Cwx7dwPf_XfhFmR7gNE
Message-ID: <CAPx+jO-q504FfVwMug3dOmPWOC_uza-LvJYA9dqOsdoYGj0prw@mail.gmail.com>
Subject: Re: [PATCH v4 0/4] pmdomain: imx: Keep the domains left on by the bootloader
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Lucas Stach <l.stach@pengutronix.de>,
        linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
        Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>,
        Frank Li <Frank.Li@nxp.com>, Jacky Bai <ping.bai@nxp.com>,
        Kees Cook <kees+treewide@kernel.org>, Marek Vasut <marex@denx.de>,
        Ming Qian <ming.qian@oss.nxp.com>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
        Sascha Hauer <s.hauer@pengutronix.de>, Shawn Guo <shawnguo@kernel.org>,
        =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        Xu Yang <xu.yang_2@nxp.com>, bui duc phuc <phucduc.bui@gmail.com>,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX8n1VZrpAuh1g
 C4GsrETbi6MhH7vEQQnfepaw4hWazJjjKyKa8EWVrABpDnuPx+S2/G2pK4hkSTJxjHUzbOBfBFy
 s7eCuQTcxfPeZixrRqmKY75ryD79KBm/FVs451idO90ePYQQ3LtJ7UTmiRdYfs+8AUKSxM6NpCZ
 f831N8aQTnBhEPC2jrDPwlFrN+NeKwEZNq2tzAXZlfifgLrhhV7bK/f0tXxmTH+XJiMrrfhUwY0
 20YvTfWFYUjpkXgJ40UFM/pfVd19Zgf1Zj1uDJ34Pw1y/ljUQ4AriWT4NNOJ9OOlJZoU0k6FVBe
 ZjEs2zY77Udi2ODYpHzX83UU43eJdHhaEDnIuW1jFOJRJQV+8yyDi/s0KT9/apebEC5wQP6QH67
 PUyFih5Q7+ReLYPQfNO8cZXp8WSue0l0xSlHEqC2zIGsdx+v7G61ugQfp1x89xmX+yysUjRfMWb
 hkbUbw9zSEchCUJ41kw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX/t4ME/A/X1Lk
 UMikAAVdhPhlWZX0jp57v54FqrWBf9lrrnEkvDIjLDCkj7TpNuyGvsWnmjRgPGFz+0Pt7iQ2gFQ
 IHP2ofYbKfIqt3wWEVnuvwncwiKaz2g=
X-Proofpoint-ORIG-GUID: P9AESVe1VGxDSK3FsuoEtLNo2AQMfvL_
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1ae8b2 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=r4OjQRZgDwFT0wjx:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=iP-xVBlJAAAA:8
 a=EUspDBNiAAAA:8 a=KD1g33ze4SQHK4YAthYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=lHLH-nfn2y1bM_0xSXwp:22
X-Proofpoint-GUID: P9AESVe1VGxDSK3FsuoEtLNo2AQMfvL_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100019_906011_5B60336F 
X-CRM114-Status: GOOD (  34.04  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 5:00=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> Hi Ulf,
>
> On Thu, Nov 26, 2026 at 2:32=E2=80=AFPM Ulf Hansson
> <ulf.hansson@oss.qualcomm.com> wrote:
> >
> > On Sun, Nov 22, 2026 at 9:51=E2=80=AFPM Dario Binacchi
> > <dario.binacchi@amarulasolutions.com> wrote:
> > >
> > > The i.MX8M power domain drivers register all their domains as off.
> > > A domain left on by the bootloader, e.g. to show a splash screen, is
> > > then powered up again by its first consumer, which on the i.MX8MN
> > > turns the display off and hangs the system.
> > >
> > > This series reads the state of the domains from the hardware, so that
> > > the ones left on are kept on until their consumers have probed.
> > >
> > > The first patch fixes an error path of the blk-ctrl probe. The clocks
> > > held by the last patch are released at sync_state, so they stay on
> > > until all the consumers of the blk-ctrl have probed.
> > >
> > > Tested on i.MX8MN (BSH SMM S2 PRO).
> > >
> > > Changes in v4:
> > > - Register the power notifier before powering up the bus domain
> > >
> > > Changes in v3:
> > > - Add Reported-by and Closes tags
> > > - Drop the runtime PM reference synchronously in the probe error path
> > > - Keep the bus domain on while the state of the domains is read
> > > - Remove the domains before releasing their boot-on references
> > >
> > > Changes in v2:
> > > - New patch
> > > - Release the resources of the domains left on when the driver is
> > >   removed
> > > - Take the references once the probe can no longer be deferred
> > > - Clear the boot-on state when the domain is powered off
> > > - Release the references when the driver is removed
> > > - Rebase on the changes of the previous patch
> > >
> > > Dario Binacchi (4):
> > >   pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failur=
e
> > >   pmdomain: imx: gpcv2: Keep the domains left on by the bootloader
> > >   pmdomain: imx8m-blk-ctrl: Keep the domains left on by the bootloade=
r
> > >   pmdomain: imx8m-blk-ctrl: Hold boot-on domain clocks until sync_sta=
te
> > >
> > >  drivers/pmdomain/imx/gpcv2.c          |  77 ++++++++++++-
> > >  drivers/pmdomain/imx/imx8m-blk-ctrl.c | 156 ++++++++++++++++++++++++=
--
> > >  2 files changed, 223 insertions(+), 10 deletions(-)
> > >
> > > ---
> > > base-commit: d0f871bfb831705d9f55479f5b2b40f636ea7b16
> > > branch: imx-pmdomain-boot-on-v4
> > >
> > > --
> > > 2.43.0
> > >
> >
> > I started by applying patch1 for fixes and by adding a stable tag for
> > it. Deferring the remaining three to conclude on the reviews.
>
> Peng has now reviewed the remaining three patches too. Can they be
> picked up, or do you prefer a v5 with the collected tags?
>
> Thanks and regards,
> Dario

Patch 2 -> 4 applied for next, thanks!

[...]

Kind regards
Uffe

