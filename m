Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 436C0606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d1+1+Jj7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fYM6BY0Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rkeemapz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=; b=d1+1+Jj7WixYK0
	Sb8tc/Ce+to88JB2gtYfOYyzesVvDz8FSkxYgP8IEJM3Him2cjS2lWKBoveUN/s/1/6ER3csxOVy8
	DscqjiKMiExIbBM99AYBRVNQIB/rPxb2sN9qHoZIrGi5kCvZKxWVazBKHCjyyWg7EqOnlC9DH5UH2
	kzcOl7VGC5rslxPrG6a1PqSVHFLr6EZ/77MN7g67S/lgQmYVsIjUq+TrmrO8KbgqPmOVnEqyOMYeB
	cgUgFSTUHsP7F62W29274VGG1qipIE09yfBEJkk5niw+/zdX4smljNJSd9GBtlmkChsxwIMEJBnNF
	6XrLeLwlU6XcrF8iXD7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazMM-00000009teS-0qcH;
	Tue, 08 Dec 2026 17:52:14 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazMC-00000009tbZ-0k2C
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 17:52:10 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HLhc73394987
	for <linux-arm-kernel@lists.infradead.org>; Tue, 8 Dec 2026 17:52:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=; b=fYM6BY0QzgVfkjYk
	sAaNnzI+kF7aJTus3rByERN2u1YD3zKH4xwrNKooa1kS1wJPz1QlGf3RNXvMTdDc
	5Y2rVKAjBYEUb8CE1k45JV8JnG0knKjI//aNw4G68Pp9Fx83ADpFN7ixaaWE++hj
	6vaY9/BXUaZJHdIM28ppKjF3t55nbrPIm8mQ2jo/qqg1aIl9hJgZ3KK6Q/BpVPVW
	CCoUfAXjI5KRyzaWP3Yt+g+bAFwq3H/szdPcGg5cELj8sXt1R5607EP0WhdEybVV
	HUveJvmjiYarNEB7Rn5bkVrj3WFXhAqBx0b1Mw2v5sJP83Cx4TP05tH4PjkwxLHJ
	DwJ+MQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcvfge-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 17:52:03 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so63144a91.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 09:52:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752322; cv=none;
        d=google.com; s=arc-20260327;
        b=ea3jfcEILyP/TsAdF49QTxC4yTDqbu1LcONFpVDePpHfIhi1nMFYvL8m6NEGY/GpL3
         d/BKcorFlfyrci9ppJH7mZMIepM8uZOeX5JQJ2+yvrKj3OXzTp/6+rxD52HifNSDP1m2
         ZaxUxuVNCiceIrv7aOg2hZ8oUiu5iU0TkB4GmlRNyd5A4iViG3Q5oEZ6BmQ+QQH1hpl0
         R6VLCYs8iRJAPilqd+swbasAY+y+8kn35wrroFp8gkWI5rwODmVAy99trVw2SAfI0/G7
         w4qx3m1jxf33i1ns/9oVnU66PMPmLviOu+eSqsiy/9na0iXgbNRMSZM/0CGcvTngnBtZ
         t8Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=;
        fh=Q3nmD4LhvimIsalqalL/4GlNo7r06O62Etp2pzxR95U=;
        b=QvCdJWEUQNDmy26kM49Y82+JSqCkWsIC0z1sVIs4H2giRTpXVPdfc/0Kp+7+9aT/Lh
         jEFHd8HhRBtbOHY1/Xwe4uNDntj6rQxedArUZo/vowDEnIgi8wYyDwGVKtfa+8Bc8kaJ
         pfMBE4l6FK9lPU9ingzafTg2Z4QolNMK9wV/PdGKpkr9ezNpNQrBImfYaLLYXuu7ZnyZ
         DmRHBozNlTEAIhi94U+WwNmzi52HqmrIt0RnyMz2tlNJaRB8KdJOBS+Re+RJPa3wwnSI
         WPFcEcdAKU6m31lBs1pBTMaPG7syzq4YiP2Lv9ZiF9sX3rfYiBYpMOsEWq4UeV9LArIf
         lSsA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796752322; x=1797357122; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=;
        b=Rkeemapzkln5v/OAhCerOYobXG+/LW3DWbxSCii59GPJP1MiOs+ZukvwSWdj1S1v7R
         r0dW1s/W/tKqSRJNgjeswb/OmL6q1I7lOrcMvhnp0SriA374CEbqTzys728jjVlcubJy
         9Sue/oytuJPKMAozvpERpytYYeHsT2dsARu496rKrdc2A0jrQSVnebGIx3W9yjhSk4JW
         LYc77R/fztWUKHelwqNKc+GOFuxJc8VS6epmu0h+Nz06s3+7FsUvJh/ImRYoKQFCVBCQ
         pGuOLv1JSVeIoFqWk8qyXSKIM7asoInKGeySQS+yUPKFA1DcHSczGZPpZRp8pLlfNNum
         VgJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752322; x=1797357122;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=;
        b=L2PvQZPslp3uQ2eg2MWniUWlC9yiDNdLUR6P9xifMgTYb9IeJ1qyG0g4OW9MHIcxgF
         SSZaZHI9KQzgyY8cmadjCPbhQaqGy0b/NkiJkQVDdRONXD7EX9EsHiuG98oR/0XlCSCG
         w96rUZyexE7QQFkCv/L6iXyvhSJc0B3Zq0Et77xfjRvJlrM18RatdKSdUkmraM+XMhV2
         jMAsCaBkr0UlvElMQpPFfIA+0GJ4ku+NVpVqqXPEVtQqbGpr0LBt2VE/HUtoNZ4OQeU1
         t+bU4Ce7j2y2/7q70117gD/3O92MMzyVoR4ni2LQAIi3ZSIXPnx2yeSw4H6OpRXDWjD/
         VZmA==
X-Forwarded-Encrypted: i=1; AL+hErFU8QaYqkZpz6LgLsai/PWEW4DWjaFvZ3JV8v94xz34O61freo/htEmNVZos6RPKygCQzjNv1gQX+NYptwRAw2o@lists.infradead.org
X-Gm-Message-State: AB4q+uGNM7PabeoHKPn68EhWKQjgElpf2NpsERjTV/j1bAK/YYFiW8op
	Wa0pWOtggmw5P1JE5XsvR6PdQ4Z1/3eaJ1VNWWGSnUWv/pTem6mZz5O6pc8tYxTgovdioN4YEhL
	b0qNQz2uksGpDsJcPLx5tsKfLUh6AgCLL7xBpbHlYP6xFnsYJBCzjhZMPYkGom3rvw8dps/P9wg
	XQcrZDZwX4c4onQhVg1Ba9sUXTGC8mc95Vz86RzK7/VfZMsh7N/a5+
X-Gm-Gg: AZFdTZeBYUC3woMyVnXpQErstWnFx2u+L496nGL4d0TVcwxojlR07Nngn6d3zxX/DG4
	Cn1dYfGjCiJCZNRdc0u1g2HRpszX0VsSBT5RVkwuryRUXkMohXMGF4bnssBtmtj+MrB9fMCPEPg
	F9waHPFG65DNsEZU6ClryOt2qGkpnG3sNGb4igTyld3FFeOWRX3nNbsl+9Wg==
X-Received: by 2002:a17:90a:d884:b0:3a8:a1f6:3b32 with SMTP id 98e67ed59e1d1-3b86f70bda5mr302740a91.38.1796752321644;
        Tue, 08 Dec 2026 09:52:01 -0800 (PST)
X-Received: by 2002:a17:90a:d884:b0:3a8:a1f6:3b32 with SMTP id
 98e67ed59e1d1-3b86f70bda5mr302714a91.38.1796752320936; Tue, 08 Dec 2026
 09:52:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com> <f6c68205-8d12-4175-b516-e43667ab7538@app.fastmail.com>
In-Reply-To: <f6c68205-8d12-4175-b516-e43667ab7538@app.fastmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 18:51:48 +0100
X-Gm-Features: Aa3M54p6by5-1iJB1OPnWyw_y9dDNx5nEmcpE4Hlid440_A9WUe3V8gu5s8x730
Message-ID: <CAPx+jO-uXEgMr7LsyKgZJCBdZJUs6_yV0T5Edtj5A5kTxXR31Q@mail.gmail.com>
Subject: Re: [PATCH v2] driver core: fw_devlink: Print supplier's fwnode for a
 pending sync_state
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Geert Uytterhoeven <geert@kernel.org>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b1843c3 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=iGE4LVcldBFdBkTZIm8A:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: 7_yB4J21Qp1wijv4F2Xdafqgd6h56vB7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NCBTYWx0ZWRfX0UYPkwSj4YMx
 UhV3xcnTT6r07zRC5nGTOwA1sJnWfb3aiUI4ck59pqJGtmx3U1GbertfKxoMcv8/xEVntzcM0sF
 op379apWtNPn6rA9ifb4aWwXxXNARhRplULQQ1S4C4+XNlbCTsdCPBG7NxsabLLde/trMBHzvWZ
 1ywThcGtWXwk17O1gv6apTCh/MZ22AGSFeyWQagsLwrku9t2zGPNAKMWxWlP/IiDs7OpgUQiqwp
 8pxZ+2/S0eMYPf0PtBb19PUukswK4l8MJPKKrJ41IyFrNPTTUMwzOmGsW9gGYe2zL5Z+V2Usdnu
 FTyPcI2SQ1rI7f9i8+VcZoN/fxo5i9GKLgAi+o/cf+BbugrxPsQLlPmDzLyp3k+qBIqyRT/ERzA
 wRrYvIkitCvMyOTlNEzECvhmbUFjpCDg1rlOn71rv9Ct3cQUGPnmGJl7FiOCe1E97cskm2r5581
 3vqD/OKVdw3Tc0C7SSw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NCBTYWx0ZWRfXxLEIrx9j6n29
 5PtEvwjo0VyAVFlpdp6zAs9QjTz1ZZOjs1K3RhXdhvA+GI/sWC0VAHQXZSV7E+q7/XdG9zzxyov
 HnpZR+W+f/p0LKSrhQgIsg18+1pX1pA=
X-Proofpoint-GUID: 7_yB4J21Qp1wijv4F2Xdafqgd6h56vB7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080064
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_095204_331473_70E9A401 
X-CRM114-Status: GOOD (  22.58  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 3:22=E2=80=AFPM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> Hi Ulf,
>
> Thanks for the update!
>
> On Tue, Dec 8, 2026, at 14:18, Ulf Hansson wrote:
> > The message that is printed when a supplier is waiting for a pending
> > consumer may in some cases be misleading. More precisely, when a suppli=
er
> > represents multiple providers that share the same OF node, one expects =
that
> > it's the provider's device name that is printed, rather than the suppli=
er's
>
> ... the actual provider's device name ...?
>
> > device name.
>
> ... than the first provider's device name?

It doesn't necessarily need to be the "first provider" that becomes
the supplier, as that depends on how the framework decides to assign
the corresponding fwnode that is used for sync_state tracking.

That's why I decided to use the supplier/provider terminology. In any
case, I leave this to be amended by Danilo (or whomever is going to
pick this up) when applying. I am fine with either wording.

>
> > Unfortunately fixing this accordingly isn't straightforward, as we don'=
t
> > know the provider's device at this point. Instead, let's improve the
> > situation by printing the supplier's fwnode, this should at least avoid=
 the
> > confusion.
> >
> > Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> > Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
> > ---
> >
> > Changes in v2:
> >       - Moved to fwnode instead. - Saravana.
> >       - Updated commit message and added Saravana's reviewed-by.
> >
> > Geert, I didn't pick up your tested-by as the patch is now using fwnode=
 instead
> > of the the OF node. If possible, please re-test.
>
> Same result as v1:
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>

Thank you!

Kind regards
Uffe

