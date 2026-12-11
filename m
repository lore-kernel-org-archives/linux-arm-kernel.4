Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C96B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 11:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fIVuTLPE;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K4hHqFhM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZSXUGqrE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q1viXWYjHYQ3RfMjRfk32Cwt8uLOhaDHSv/qdlyocok=; b=fIVuTLPERTG8Gb
	5Kq1Q0QkwZZIza4ZkvrhZsdOrJRDoMJT/3XXnC47VSuxmNPj71fuO6oCL8AbFtjmjODvdVWmEZaW2
	nXUCydD0VTsAF8D5KWdLWdMIFgc1+4BVqrT5rJbfxIyY0fcUYa6gq5xLnyfdjQ9BFKuJo60qBcYUc
	fKenz+0d0M3BOjCPtvhYgsFY+l31A2UPJy5Bvtj1mu5M9elvD5qVoiOmgFTi7z9yfkg6uFjrqsRbc
	6+J+xJAXaDkl8pveZy27TRnF13YjQzAbnuE1wLbNaj40MCTNBjH6nWiQxGXG0XSpCUW7cXU87jnZG
	RPWRtSd9wc6QdfUpKtpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyWT-00000000X0u-31z9;
	Fri, 11 Dec 2026 11:10:46 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyWR-00000000X0R-1UTp
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 11:10:44 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVWo2019498
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:10:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q1viXWYjHYQ3RfMjRfk32Cwt8uLOhaDHSv/qdlyocok=; b=K4hHqFhMEgVJ/wCy
	58fE2bI5u7Me4/xNcvLEz5EDYJYQ+eENrUSXq3nY/8SbyzuIhC6J8YATa2SO8mVH
	dpt9xh8voqyquECrsuNYD5IXFNaFaIHRugGimiI6uzTuqHjUWKKfiezwTurCCVXS
	othE6cHTMDXxJYbZIxIQifwYU0OYFn6orgsjLjdZ3tZD0VV+ibomjcrS5CV73f+e
	VafvVlL6+L2BL9eIRdgvidw6LZ2wdz4qyr39WmvY2GKMevBZp54i9AxCn2xt5AUl
	jfqdomE72fl61/lPFhw409mYfet89AmyDZ6HoKkc4YC0oC9Wne+s6ov7vKvgHd5s
	3CqL1w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1u2a7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:10:42 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0329e57eeso8155745ad.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 03:10:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796987442; cv=none;
        d=google.com; s=arc-20260327;
        b=r7JawCntE+RwndXSd2wZ+Ln+5Ut2kRHEw/U++WBI2b2UaEyfQ0qYKmmZTwNbdsj3kW
         EPQDJiPHurecjryFkOVYWG7Q62oFlbyFkVTGhEizT8d3n6oo88kiIl3kOXDbVuxlKeZQ
         aoF7pJs7HpKm0MOQEeEwM+RWsxYEVejX6KHc3BhEJ5vfRxkJx2tRCKQdKmIWgRt/Hm+5
         y4TZuZM5TYlqc+Zw8uWwUerCOoChj6m5oSftoOjf/bqaLz2CcQVf9vi3dZV3y3VfMzjn
         ELDg82xGbggPKIgXEjzYMRb2sU7maqYqzqLvCJPllO5JPVbgc9jPuw4lkgo4wQxMw/ly
         iNFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q1viXWYjHYQ3RfMjRfk32Cwt8uLOhaDHSv/qdlyocok=;
        fh=tvbIASt0E91WWbBTXg7bnZ3RN5aCN50MArAxaI1Hhjw=;
        b=DAR0STBmEpl51zSk79S7UlpwS1sGz8ZUvChyvjj2IMoxV4do+o5hlBQ9ypZhg2zW5O
         8Nhw7p7tYUnP2hcCO7ZnRKDhm651xngwUi2cb1IuhWeHJUnKiDocgxckg6IwFSn59Cyp
         NjoSxQ5zxxxtHcOEXm8riYwRawR3FTjXASiL9e9iiaJzFI2nAH5pf5Ko06JVpFvvjuHI
         XYtwcyB1npR89h+WqQ+bmK2oDOy1LsN2UhwLEFbwI+Lj+/SDnt3SmQ0kCDnP0cyU2a7d
         lcf1GJtP7lYYLDEiK53AAH4K2c2AAPTJ8N53RrKkTRiD+gFKrjw8ODiPQTvMc+JsToZn
         dLeg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796987442; x=1797592242; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q1viXWYjHYQ3RfMjRfk32Cwt8uLOhaDHSv/qdlyocok=;
        b=ZSXUGqrEI4cMT+hidhSsI3kmEojqZwtDqmt+ACyy93pqjJBics6N+TvzZqyQ82yh5L
         fWtvrVrf24DM9WRKD+J28R6MwN0Ep4oAte2wJYsCHvJkxuKx27o4+4b3AC0QAmPC+uYJ
         Q5nBDruAplCDRTrAHPw2P18nIfnZD3yRN6o6QwXz4MkQjF+0JrQdVG5KVI/wjzdOETkb
         3p5kFEHg7LU50WTJOD/jwIOD4Kbz6sArwCuv5Ff2CwN/13CVgjyi2iOIx7sGSIYS4Dgz
         +FEkL49wQCe4AMFgQcDv88WfotaS5XgRr5e1TwofljUA0aaOkcjDHWAVQnww/RFoM5LR
         W7fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987442; x=1797592242;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q1viXWYjHYQ3RfMjRfk32Cwt8uLOhaDHSv/qdlyocok=;
        b=mvSqkzjkNdSkixHGJTt+FogK3kfbN/XDSAjASqRbt6B6mhmWlmSvKSojnQnFpK+NIA
         kAefvsr5xHXs621B9gaNNLNRzYQXjvTN1sF1JwAJBqLVy9cqGB3TEnCP0tLq8f1bJEoV
         lqFMudB2yr7cLqlygJ2TloAhfW5i153qOAfs8ctqyb4nF1ho4FnZQZkUPN0AwrrkP66f
         MMxfP6ZDWJskU2HQ9oF+gVXpZTUfcF96CtJyuhremWCYwQ7OK3US0Bx7gHiLRiKS8fV9
         zGCNzCpKnHhLwx2ykiaRPBaedZhOichNRau1zrJpuViUQiDpjAXN4BsWxsswl/KSaOXH
         oJpQ==
X-Forwarded-Encrypted: i=1; AL+hErFNpWqLy5XwwVyyl/2Vy5W6Wvqq4UBFbM6gy0ryfBfY3WCiPg149SGpqcnpJ0iakrTUCRDmDryN63jSmd02vg95@lists.infradead.org
X-Gm-Message-State: AB4q+uGF0GvagcFxTNibqINfQ1rpmBk22h/Mn/+aWKQDZrVl6Dsvf8ef
	2eUwMgr+WzQGvZ6N3h1kn9mpHnqXQ0ZjXJkEU1ThGWvSEAp8iDuUBl2BNpQ/j7wOu7ztinUvB2q
	u0zlXVMU2CG/cyhmv3+f/Zjs7QHe+y9j5TJG15HC2GBqHVmKDdLUicu7sQ1g84dh9KyvIXxRgMe
	uCQTGbDfK8ZuIhGPbJqQrkYqZgArzyFvU8idNI8T4Ck/i0cuSaEnbr
X-Gm-Gg: AZFdTZfnS9BM/ZfPJTEmHGyETHWfuTSYHMDgnrLHwZs9dGf8DJ/uthYyXl7ihmlv9zp
	1R0eIgP7+UAB0iWT4GiIrxvuiP54ajZVoKgDExuxlrYXlbmxtZf/muzm/NpkuH1kjReLT11EFbj
	775EcONhOr2xvTPCo7D8V7daCURL6UAU3hEu5Xaf0PDaiWUpWGoD9nzipYK1bWx3bp7Aiy
X-Received: by 2002:a17:902:d4c9:b0:2e6:7c6:8d40 with SMTP id d9443c01a7336-2f47bc508f2mr23828155ad.27.1796987441873;
        Fri, 11 Dec 2026 03:10:41 -0800 (PST)
X-Received: by 2002:a17:902:d4c9:b0:2e6:7c6:8d40 with SMTP id
 d9443c01a7336-2f47bc508f2mr23827985ad.27.1796987441447; Fri, 11 Dec 2026
 03:10:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
 <CAPx+jO-14ZagX-mjrR26nnxmVT33gk1z_Pq_e8n_QofNWrmPag@mail.gmail.com> <179696968787.51584.15403150573113214875@gmail.com>
In-Reply-To: <179696968787.51584.15403150573113214875@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:10:30 +0100
X-Gm-Features: Aa3M54rEsTQupQepP-G8mlK2yxvvScDVk3_P5NOPnZXNQN9RaqNnAiiMM9_upcQ
Message-ID: <CAPx+jO9eaUsyKuohm=zj_R1cZvPE7g3qXQJKtK8ePtz2i06BXw@mail.gmail.com>
Subject: Re: [PATCH v3] cpuidle: psci: Skip Gaokun3 cluster power-down in s2idle
To: Lee Youngjoon <getfeus@gmail.com>
Cc: ulfh@kernel.org, rafael@kernel.org, daniel.lezcano@linaro.org,
        christian.loehle@arm.com, krzk@kernel.org, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX6t5gY0RmwNeO
 HySRABvbgHHM2V+v88bPJKeDyDcvftF4jB3+ZjZl9K1pcdtuWME+O8P7Qdyw/dWBDVFpJHt4xxa
 vp0TKDymdx3IDO9YM+WmjUnauYDEYR4hYrBI3j/C/GdmJQx3uYC9zL6P07ZwN91YvCsNXReAgor
 9AvYqTIiOmgLeUsjHU5LUHiyJYg/doLr0lf5McjInGYQNV147ebGJ0pTNgfqxM5ALzMDaho+3PK
 v2c0W0YcBscT4wgqEcSZHZgWL/SKBsYNK9GPlgalgq9jitK3iGw5ThJ1/2RHjpXv8gVyHkqYprp
 04CtDPJmr/NOw2t5Z6fLexjMByQCOar4YGxDBtgBIpOBbKTVdreIctQ2oA/3WEfrSfAzFp8cRIA
 pEq7ob3xdpiesh+t5EUAV03+r8ZV6vE0SIrQQERGFnaZgCUdBpttRIq2+cdOL/wtFhPxJgi6P39
 W9+Rigzs78YKx+eKwlw==
X-Proofpoint-GUID: YcrlDC-8WiqBslXpz7fgT99QSo6BRNvh
X-Proofpoint-ORIG-GUID: YcrlDC-8WiqBslXpz7fgT99QSo6BRNvh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX8L7K987wtDJZ
 CynyP+oDH4mOaiHLI4LHL/nXLPwbf/mDjQapRmUpbK6KPwzV7MCMSyIK8BX2ptP8N2sHdQkMEB2
 VIjRZB5UtxS+jzMFYSSsK1hC9j7k2Dk=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bda32 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=pGLkceISAAAA:8 a=RGzIOliKFIMUO2UW4zAA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_031043_396291_1B4C3CBB 
X-CRM114-Status: GOOD (  18.72  )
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

On Fri, Dec 11, 2026 at 7:14=E2=80=AFAM Lee Youngjoon <getfeus@gmail.com> w=
rote:
>
> Hi Ulf,
>
> With the cluster idle state enabled, pressing the power button to wake
> the machine brought up the boot menu. After Linux started, its boot ID
> had changed. The previous boot's journal shows "PM: suspend entry
> (s2idle)" and no corresponding suspend exit.
>
> I compared two runs on the GK-W7X (firmware 2.18) with the same kernel
> Image and initramfs, no RTC alarm, and about 30 seconds between the
> two power-button presses. With the original DTB I saw the boot menu as
> described above. With only the cluster idle-state reference removed
> from the DTB, the login screen came back and the boot ID was unchanged.
>
> In a separate instrumented run I kept the cluster state in the DT.
> CPU 6 selected 0x4100c344, and the diagnostic code substituted
> 0x40000004 just before the PSCI CPU_SUSPEND call. The Linux suspend
> path returned 0, the journal recorded suspend exit, and a power-button
> wake brought back the login screen in the same boot.
>
> This narrows the trigger to the cluster-state request path. In the
> failed run I have no surviving trace of the argument passed to PSCI
> or of wake delivery, so I cannot tell where the reset occurred.
> Attributing the failure to firmware in the v3 comment was too strong.

Okay, so it sounds like this needs even further debugging.

BTW, is this a problem that has been there in the past as well or is
this a new regression?

Kind regards
Uffe

