Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A50606A329
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GIKw3OF4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pRqPBwn4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NsQrr60g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=; b=GIKw3OF4nIYPMM
	FL1zy2pc2Xose9M8szeCgpazNjQTowbfeH/bLP5K2xZU0WGIy64soLNdqGCRQpzYLaKW01s4EJdzL
	p61UaaeuxIKnJ5hwY8gFZnJ6nDfS2i2qkniUM1qHQJRqWc1iC7c12p/J9XHu5x09x8SVprLMsr1KT
	UM3OJpXn9CT51NVLZGjVto0IGp8gTJgL4+UaYG0lp4EfpTItrKe6t0HbqJfIPis85mtZVP9Eh5xps
	LhdQlSnz6kyxZpdaXs094g+K+pQs3w0464V4fd2ALA8k0m7AP7yT/RjI2KxhDQfE5DTgeubDSslSC
	TPOGUrDYJOnMxAuYsMOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2XQ-000000019aH-1Exm;
	Fri, 11 Dec 2026 15:28:00 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2XL-000000019Yp-3JfI
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:27:58 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvere2837473
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 15:27:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=; b=pRqPBwn41FzROLwc
	Dm39VuZ6cjd2ev5V7ChsVjrXZYFueUMG2saG1WStC10lz1o1kbWgEbJCSoM8ZE7F
	nYx7TpAIIrQTbh4SzhH+0IYqgaGzG4FdV6p4YfLFoH2IbDmN7paErDugpS9iQYXn
	hBJOgtvnVdywoJNFQA0V+ZaXHMrtLg7XfMfkHqMfjZdUBbdmMyMgQXQUkJGCbd95
	77hCwTWco0t/sWCokOjdNTYAPovnOzTOqRSj6ReO/KRWNwHN0fbF++BuDUp7VLsR
	MKLBc2Sae/dmPsYuYLXEsL6yHwnzNaNt/ZenFP9W/gaqyUElxILMTDaDLEley4i8
	x5U/UQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1uuxa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 15:27:54 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2ecff433dso909553137.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:27:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002874; cv=none;
        d=google.com; s=arc-20260327;
        b=T/UBGNxczGYz3nJfgX1pD38bMuAFzrdXipwvxWss711NSbAWxubtXCHKSxEJf2op8X
         WTeDWVtamDkQ/+DKWiXEKcr40eFqMTXnaiLqCt/0dqU+fqIYxK/X3hE2AhRWJ2FZpcL5
         Ixfl7BZDjQZ1sgYUCHS+2TXy+t4D5rwJckKkYnZCiSfsCmT9K09P3RjvdGl5K33ARB4h
         Ui79W10PlNElu4f8B1K+Jh3RRPp0Cefgo537KXXnrO1ZYlSvrCDIa885V9ifd1UBIMZK
         eqAyuQTI6GQX+pBMnlvkTbxBehqyFtnMBeRhzu+Ln4svZNCny0fb7g545Pd+sjx5vMHS
         L0zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
        fh=O8bCDTVnuMD3/JwJC/LNZFkanZm5531USy0QOpvzOzQ=;
        b=IKEowUgHzv4qU/aYux8+vTTraa/sj+pSpaJX6JU0KlXIMspqdAhgmurH/o06qTaKS4
         1c8nEIVIqYt/PFN0wIAQqIbJ0pZb2cFG7UYfYFFhnNfc6X1QfSJmV8kulrVJ8AZn7lim
         OWdU4Bh5LyFQ7QtWt7thkypyw4pyhAijB7KqRlj6inQarj0zDhZkjLZdEOO9mn6JpY8r
         CEhuyBnQ0ldDzJZLpGtc/ERh3tpFIs6GndpjwCkEOBI6euEk11PDug+ZM6Wr/RghR+cE
         xLgJCDke5nQ2RvNsKs/zJNP19+OLYOJzzI2Lgkdmm4f2pHZY7+b/NyjFlOM/rF7N2gu+
         wHRg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002874; x=1797607674; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
        b=NsQrr60gt6tIPDfJLZUeAr9WWREvv4dYLHyDrSsGWsn+Y0QOL31VtpWAXWxKAubvhy
         cgqoPU6yEwuXcJuq55bsJZx71la3IINnHOmLo8XqzNhEBanlXHD4ZzDyCaSKoWfAt1et
         ngTLvIXTgCZFjFj2GZhlYJ2RBK27JpY1wO2NcEWxAHoEQWEkrru8wAGPKgK9YW0tc0UM
         t/GAw2a7AD91weJDCrIuoJd6ZVSPyKY8doI7aYjxmVTB6Om9LsB+6qH7sJ7hCx+kdxr6
         dNLjPdlO1mMdVmtkN6029aY609JE8Rr3AVT0YTT8in94XJUAfgChOeV8Cbm50LWj9eo1
         COTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002874; x=1797607674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
        b=q7ERFYerjVmC0soQFKhpqxbUL5SRJBXRnEDzJMFfqI6mJ9+fcmg9lfxYpIBNApQktm
         q177p8bJem019CfhvEP8+VIiSvhSydrlwdAjbrQIgmXxTc7jZ+PmfGmnShERZNEK/ivo
         KBgrV6Db5YvakyygoszxLipNye+VRVVwgGAi4R04v8P3k7WICx2jLmC9htXLoyMpqmfe
         +fTan/XSmB5lSbL/orhH4bGBGSnwQkb08ED29qiMPJ+ko6KIgcUMC/m2EWaUjhgrBEKW
         SYsLoSMQwMfozJFm/r9TIa/2kNhI9gjX2YsaYJiSUWjt9SqmDc9z/MVYhpgQt45jWp4d
         BlKw==
X-Forwarded-Encrypted: i=1; AL+hErErvs+5jnLmEK5JxjpaDi62IhBswFu6eIBa1iaN5CnheQpQSto+NBzm0QvM3dnJOkIgUQocZw3vv2K2lW7NchBq@lists.infradead.org
X-Gm-Message-State: AB4q+uGI00tlUKDG9UOBIkR639m5Ujjr5BVKRGGAwTOrOjtGBJ8oC16N
	Z967BOYbZnek62N2/Y5frJoJQ9YA6LZZj2n2rfxFBommYeux5NazDgXIJ1TAn3iwm1BoutdzGaw
	5ixvlIYPjBWygUZE6n1ABPufJnVhA9Kon0D8OU6yLJqB/69yya9h9HMbaLI+zRCUqOu8VpwfgjU
	+6dVzJ7yX5uTfelSx7QLB1AifKIjRmNHfj4jFyA5X0erpPeuElAmBL
X-Gm-Gg: AZFdTZfErgH4CMaSIzEXqsfDS5TZVgG7YJTjzTQoLUMwXCKjE3mCqjWW2zgEGP+wHut
	RO4BNy8TKEB33Fr/vKlHSfgAv30EnB8lLydeT4y16I/MDpy4b5G7rJ950Yzv1GXIjMZZpVjo1i9
	rEq7z1KdWWO7L5bEMP0hEsPwG0ZnMczBQbL/CFuBviCaAuCC4D7XEa/I73MzaZ4W2CqYvX
X-Received: by 2002:a05:6102:50a3:b0:7d9:19e4:3878 with SMTP id ada2fe7eead31-7db732f461amr2462167137.20.1797002873932;
        Fri, 11 Dec 2026 07:27:53 -0800 (PST)
X-Received: by 2002:a05:6102:50a3:b0:7d9:19e4:3878 with SMTP id
 ada2fe7eead31-7db732f461amr2462128137.20.1797002873420; Fri, 11 Dec 2026
 07:27:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1796043912.git.geert+renesas@glider.be> <c4947487-7e17-4ef5-a782-8772b2d090ec@app.fastmail.com>
 <aw_55_fD-XbwhzjA@ninjato> <49bf6352-311b-47ac-bdbe-18785a5e7c8e@app.fastmail.com>
In-Reply-To: <49bf6352-311b-47ac-bdbe-18785a5e7c8e@app.fastmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:27:41 +0100
X-Gm-Features: Aa3M54owLe59LY_V6JwaEudtqdmzTd_R9QaJ0vhTPTfQXhNrkOBg5wmFAhA0nfE
Message-ID: <CAPx+jO_0PDx1muiCncr_t=kQsLmGWmpkbfNR=x37A1HasKqm+g@mail.gmail.com>
Subject: Re: [PATCH v7 00/14] R-Car X5H Ironhide CPG/MDLC SCMI remapping support
To: Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-renesas-soc@vger.kernel.org, arm-scmi@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
        Vinod Koul <vkoul@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Marek Vasut <marek.vasut+renesas@mailbox.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Kevin Hilman <khilman@baylibre.com>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
        Paul Elder <paul.elder+renesas@ideasonboard.com>,
        Cristian Marussi <cristian.marussi@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXzSg8REvvezhc
 xIaHJcYdva81nde7SbFAA6rRm2WOCFhyeZPUyIa1kICrlW4NxT7NbEqR/wBiWUtlqle2f+/YWhw
 LMQQ/iJks+dHYR6R8T/jgd6jtVIdv05P+CUacR1denW4GcmFVTIYiYT200uM599DjGQcg53iBD6
 d4OIFeEQhpQAb4CKY6Bx54c0tmKW5XGyWx+/kU3Z9S88pJN6NPN3sWmuZnqC+4foPkauLhZztaR
 adGndbszrSOii0lK6m0XY1rWmGq/Wr4ZPP2oVKddLZZejhj3JQaepoe+XirYjfYHBnMD7EgGR2/
 aFthPbqnYjtCNaJcJfxAoyFBd9ZXs6uQ23GU1Q5rnH+sR2OhMwonzlSxSmTtVoV0vk+Xjs5s2l+
 2nkvFpSG41qNXJL3TKs47NPbKf+G9lpz7T2Lttw4a/V/ZJwBWETS+sfR6a4sFJZbAnSNytwmxEg
 Swjn3vC33hCHrWvUjrQ==
X-Proofpoint-GUID: CZxXauVGb6ePy-56w8WNEhK69lPWKsDH
X-Proofpoint-ORIG-GUID: CZxXauVGb6ePy-56w8WNEhK69lPWKsDH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX2FWaqY4LXQOL
 X1tfuzS6o9Yw+EAOKR4OCmj+H11yh7EpmGRoSWtd9fhbjlEnMOknawj7EKd2tRUAGfO9cQVx8JB
 RLX2nrUBJO3GPY0Y1SXzXLT5Glz6b+A=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c167b cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=3tNNdRPdIHCmiYMDWxEA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_072755_859939_9199EA7F 
X-CRM114-Status: GOOD (  15.56  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 5:52=E2=80=AFPM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> On Wed, Dec 2, 2026, at 11:58, Wolfram Sang wrote:
> >> > Dependencies and merge strategy:
> >> >   - A targets the renesas-clk tree,
> >> >   - C depends on B, so both target the pmdomain tree,
> >> >   - D depends on A, B, C, and out-of-tree SCMI quirks, so needs to b=
e
> >> >     postponed.
> >>
> >> Are you happy to take patches 6-13 through the pmdomain tree?
> >> Thanks a lot!
> >
> > Agreed, these patches are good-to-go from my side as well!
>
> FTR, I have queued patches 1-5 in renesas-clk for v7.5 (with a few
> more r8a78000_cpg_-prefixes added where it made sense).
>

Patch 6 -> 13 applied for next, thanks!

Kind regards
Uffe

