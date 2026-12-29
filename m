Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4648B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 15:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q9Hv2H++;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDEtWHr3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fN4S+jUW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=; b=Q9Hv2H++B+qsSW
	Dt9mVzPaIBKl0ataX7PA2WvaVquI5QAy3zBoxpA8LXoOcmsUpXZuhP79EXFiV0R9P5+/ERmwUXHqC
	cz+m1BZpKsRxwNAYNPIOXJh6deoJ6qJZClf1MnVjr1ISScGE6IZ7VzcozehTEn4rmx8HVsjiE9Lho
	GIQLE+r/RNea0f1NMBRYOupuje/HKiPsKCJLJrXyi6ANkzQF6G3yZkKPjn7tPYJ0N3e4At0wGukBe
	145yS6egcmrn4a+lYCjrMbPceTAeRBiuJ8MWqz/3+70jNCvYvt5GCYt0WKgJWMMInx4vqG+VQlxpS
	ddw1CD0wzDVWDXntT2/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZES-00000004AH0-2coE;
	Tue, 29 Dec 2026 15:35:24 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZEQ-00000004AG9-2TVb
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 15:35:24 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFV8L73194892
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 15:35:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=; b=NDEtWHr3ZwdZ6cTa
	8n+aq7IfDb8NTb1KPYUQaNXRe3ICyuxLtp44WJi4jGf0KhdhKIzWmlDg+pew5Kmo
	g2/mTb3Fwu4u+I6YwP2QmGXdHukvkGuolz8xa3KusoOkHTqL/WP1gcD6X+zc+3JW
	n0zLPq2iE304T58VvICSgadEvbsf7IWvqd/YA1ChtVQDcCXCPp0HsfaNCJo/Ay8V
	DhhqJc5TYZdJKqL6/l7LIBvPVcawqfxx5fxZiQ/FQisLM9yVN6WMIWfdhQ2MQGsw
	5Fe1XHifxvNK0MTeU0YwUh46smiqzI8+Pa+obQs/7r7QEreIKoh0AnLTRRFTgw5k
	nKBBkg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw3sbak2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 15:35:22 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7c862f4e7so30825405ad.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:35:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558521; cv=none;
        d=google.com; s=arc-20260327;
        b=HvPXpuCE3SIIwqc+ODla8BmIiV8hm5ioyg5IWNJnULW0eMycK8j22/wS3ZelKjyD/w
         94IznDZE3Q4c+zSm3bjGp67MWrFYm10fhvkIswStYPM5UU8QKdB7Y18jFT4+4EoC8INp
         vGov2DI9PX7ZUcRhebSP/azXLo9U593DZqWGc30JCepf31XDcl1aCN0d6m3Qsn94Fu0E
         TOip3BA0pLLDA65pSgntITyLEuiirf9um75oc5I0ENYXJdpRN8oGXfV5UmfOGnGv9WrP
         7BpJma05VOHOtscsTPm7RJvGxLdTh1uEd88sqzTTYECNgufTGitkNiHWdXyvfHZ2T3Mo
         wq/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        fh=iKsZe554SzFnIQ45kfU/YW1J9UYmHMIyMFao156f5aQ=;
        b=qRNsP1WGVnP7GN1QCQwlXl12vDZfUPa/vnymD9UBn5Bao7o2WJW5bbsyOy1zPGVTdR
         ye3N3s2+KBVCES5/l6697Yb7rMz9mosPoLpSJpvChvAp68dacKQwuimFjIB2DUcxM6LQ
         ik0WbfG4tlQ+4lNDWblqMc/OzXrKgaoi2c0vbXPsofdma5SCBfX4Ie75aSYR22K4N+tA
         5VeDdP4em6XuU4VJtHu9oj4glP44xLtjiSejd4fimFXPpUdlTD21ZtgxmLr8Yow+Y8rR
         5j2e4UU4/zwjdnkaaPCmuH62AgOkK+F9CXJjvaHdbTxSdyv2JwF0IbqD6JSoO7QjLpG9
         WSwg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558521; x=1799163321; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        b=fN4S+jUWvr0QgLGXnQlzf4nBGJS1kp3qMRHiC/hYh8vmt0K6ULtPrvob9xy1ulObWc
         rcUV0nQ9xGvCPmlqCulCwDYKzz2kOo3XvJewAcW4adPMuHVeni6Sb2QkGEkrH64+rTGt
         ntdxmm2UrlOMUH4Z9N2kzn5jpuZabj+q8eKDSdu7raGOscGeusB3PcGmT7HtdmSiZ0mI
         EV5cTcaxJO/uE3CkGG4hfkR3ZkIjDjVjjNCH+cdUFZwKOKd4Mcx/Zig7xjnAx8k5htiB
         F6JyDzz/HQWXo+ff0XekJBkjM9R90A75RYBgwN7w7EMGicoQr+UcECQ7m9sOkIijNrTz
         L0cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558521; x=1799163321;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        b=GjWFC7RV7441zTHU3stb9UY2V2HPu4xLEeGxEakKN5RT4QyvJNvbwna0FRDG47BfYt
         Jfe6D7z2dDo7W6lPsOSgfrVO6aYGnTge/H1sxb689O+OnGVJQ8mkMVM07J7X6K0pxJsN
         dD9oQVyU67lzeOjJbKFRK4P8cbJj67lkIVGz8nELTqS6pAMjB4k8DlcLMg2puDVPMXQE
         vIyhdrq5UrYvll2XxFsXFGNqh0kCc+s4TnTt5X35eoPSkK+8SHAUjLzPNkvbBWa5qHIT
         XZa1AKPPrD6nxa0ztbJ36B9UK437IUciVB8yd1ba9NDT+LRV9LF76b80AHsbLYpaLZu+
         s1CQ==
X-Forwarded-Encrypted: i=1; AL+hErFOyRRcItvOILwGYhSNWXMtDn1LDPD8vUPNqi8XFboCKJQGSU/B6biVc5yrABK4R7TXL8dXFEAXa5PBtVeJA3GS@lists.infradead.org
X-Gm-Message-State: AB4q+uG8BS7LN9YyQUnZMLPuXMFquO2CQvwDA7SziLPlKfkoAwlnMAYI
	aHO5orULbbfnUYSpNa0175njZS1ljQ9AVg1+R2Nrgkcese0GWkURFezYb7XcMJBkroBahO9LToT
	jp1FGRMxRsleoXF4Wsf9pLbGW/kcDtL1mUw79Gjl5q8iNbL74pktvtlQG3KJXpVviqKcgdGgy6S
	LkRjs4x26kOh6LbM/DgAv21OcTjKdOJWkpcUH5hQaPAk3Vkwgh3Qwx
X-Gm-Gg: AZFdTZcH9hyVh62805gYI9r02GsxXnS041dJgtAtDdJzTreEvzKpqMMbIp9jzEdZdRR
	1lms9A7eu79bbUwS+VXSEngfChBJGQt85c67dEnSpNr+ZMRAdVA/zQQYi4eRwgj85D9cEpqe1V3
	CJyXwVvYQXT1NSMg07UakuxFYFQ3R+cZ389WLRyy16M69iXcT7s56CNahW2PesUQa3nj97
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id 98e67ed59e1d1-3bbbb7b6ffdmr19132131a91.43.1798558521468;
        Tue, 29 Dec 2026 07:35:21 -0800 (PST)
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id
 98e67ed59e1d1-3bbbb7b6ffdmr19132106a91.43.1798558520925; Tue, 29 Dec 2026
 07:35:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com> <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
In-Reply-To: <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:35:07 +0100
X-Gm-Features: Aa3M54okDkDl-ZEX1SCyCBsQNKqPcCfh-BmU7Q5WgaDVOTNgtRlErihrtMPtliE
Message-ID: <CAPx+jO-G6qvHwVrmVpG59sUbQzPHd_94n-fG2EJCNwUXEa=HnA@mail.gmail.com>
Subject: Re: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
To: Brian Masney <bmasney@redhat.com>
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Russell King <linux@armlinux.org.uk>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        =?UTF-8?B?QXJ0dXIgxZp3aWdvxYQ=?= <a.swigon@samsung.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Maxime Ripard <mripard@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX0Gg2qiJOZmxi
 Et7xCCK1FAo+DRT7kfhu6Mtduj/DJHOjEXtVte3KnxS/B0qnEurTluB/6PCyo+eRmezNqeq63a3
 jV1ggDWZNGKrmswqiK5HjYldIHGmP1k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfXz1snoVKiehfN
 dfJlvF3j/0tgUElHLbP3Ke19idD0iFj3T73fvrItnIp6WXn3hY7rwfy74r/tKRLngY7bYSY5fgc
 8SN25rU8VHYduhzJ+drzXNBbE0FEdUYBcydPOfSIk3P0cOuYqxI/rhlFi4Cp+KCX6KQFbv7e56b
 oVQNErUK4QolkzVv+ATkmPdj3pPTBrSE+LWJnro8STOdLd4HHsgk03HmMPzYG8UQUyr+p0O3pfg
 bx++7HDhxSt+3tdcjLQakaP02wCz7UnAhqWSb9vGpYPXD1MvOF6hY+ej0BY7vY9FYZnXuxYkjD6
 CpG6ZkdnPa9GLbLohNBSCBU6JufFKNLxl5jyoHFwaoci3z8Zd0TfxwsBZFqQmf7vg5UYAY4aANn
 loR0lOLsI4NmsSM3ZYx2LlLFGhHnYkzPIcrUl2P2Gr8v4T3UnizmYGgaDoaFkq4Ag2cVZbbkD40
 XPne93aWniFDAkCGPBw==
X-Authority-Analysis: v=2.4 cv=NLVAaE6g c=1 sm=1 tr=0 ts=6b33d33a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=OGjWj8McAAAA:8 a=EUspDBNiAAAA:8 a=20KFwNOVAAAA:8
 a=OXugWyjw8jQUkc8W5_0A:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
 a=UYjydHh6ynBBc6_pBLvz:22
X-Proofpoint-GUID: i8vUeYHuI_tCwDkMW6NPJif6juBdk6uJ
X-Proofpoint-ORIG-GUID: i8vUeYHuI_tCwDkMW6NPJif6juBdk6uJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_073522_639989_F7F695EC 
X-CRM114-Status: GOOD (  28.40  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 4:29=E2=80=AFPM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:
>
> On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> =
wrote:
> >
> > A single device node can be a provider for several kinds of resources a=
t
> > once (clocks, interconnects, power domains, ...), but the driver core
> > only allows a single sync_state callback per device. At the 2026 Linux
> > Plumbers Conference in Prague, the discussion settled on rather than
> > having each framework install its own (mutually exclusive) callback,
> > the clk, icc and genpd subsystems all install this one shared callback.
> > Because they install the same function pointer, there is no collision,
> > and every relevant framework gets a chance to run its sync_state
> > handling once all consumers of dev have probed.
> >
> > Link: https://lpc.events/event/20/contributions/2504/
> > Signed-off-by: Brian Masney <bmasney@redhat.com>
> > ---
> >  drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
> >  include/linux/device.h |  2 ++
> >  2 files changed, 32 insertions(+)
> >
> > diff --git a/drivers/base/core.c b/drivers/base/core.c
> > index cbe05197d4a0..3d35becbc076 100644
> > --- a/drivers/base/core.c
> > +++ b/drivers/base/core.c
> > @@ -11,12 +11,14 @@
> >  #include <linux/acpi.h>
> >  #include <linux/blkdev.h>
> >  #include <linux/cleanup.h>
> > +#include <linux/clk.h>
> >  #include <linux/cpufreq.h>
> >  #include <linux/device.h>
> >  #include <linux/dma-map-ops.h> /* for dma_default_coherent */
> >  #include <linux/err.h>
> >  #include <linux/fwnode.h>
> >  #include <linux/init.h>
> > +#include <linux/interconnect-provider.h>
> >  #include <linux/kdev_t.h>
> >  #include <linux/kstrtox.h>
> >  #include <linux/module.h>
> > @@ -25,6 +27,7 @@
> >  #include <linux/notifier.h>
> >  #include <linux/of.h>
> >  #include <linux/of_device.h>
> > +#include <linux/pm_domain.h>
> >  #include <linux/pm_runtime.h>
> >  #include <linux/sched/mm.h>
> >  #include <linux/sched/signal.h>
> > @@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
> >  }
> >  EXPORT_SYMBOL_GPL(device_initialize);
> >
> > +/**
> > + * dev_shared_sync_state - shared sync_state callback for multi-resour=
ce devices
> > + * @dev: device whose consumers have all probed
> > + *
> > + * A single device node can be a provider for several kinds of resourc=
es at
> > + * once (clocks, interconnects, power domains, ...), but the driver co=
re only
> > + * allows a single sync_state callback per device.  Rather than have e=
ach
> > + * framework install its own (mutually exclusive) callback, the clk, i=
cc and
> > + * genpd subsystems all install this one shared callback via
> > + * dev_set_drv_sync_state().  Because they install the same function p=
ointer,
> > + * there is no collision, and every relevant framework gets a chance t=
o run its
> > + * sync_state handling once all consumers of @dev have probed.
> > + */
> > +void dev_shared_sync_state(struct device *dev)
> > +{
> > +#if IS_ENABLED(CONFIG_COMMON_CLK)
> > +       clk_sync_state(dev);
> > +#endif
> > +#if IS_ENABLED(CONFIG_INTERCONNECT)
> > +       icc_sync_state(dev);
> > +#endif
> > +#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)
>
> This should not be needed. We have stubs and
> CONFIG_PM_GENERIC_DOMAINS* are not tristate.
>
> > +       genpd_sync_state(dev);
> > +#endif
> > +}
> > +EXPORT_SYMBOL_GPL(dev_shared_sync_state);
> > +

Nitpick:

I am not that fond of the function name, but I have no strong opinions.

Would perhaps dev_generic_sync_state be a better description?

[...]

Kind regards
Uffe

