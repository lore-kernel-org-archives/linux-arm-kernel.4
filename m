Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10588606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 13:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aQUMBHus;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU3czHt8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=apEQLqzz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U3e5Dbj/zqgQNTQLPezCf9ZKb6zxL7GCfL5fecP3dEE=; b=aQUMBHusFHLCSzr+wuktKcSVzI
	WtJa1FeJgKXlpX1Mb1GBFkbZn/HTKNzOn2eCfbaLlimzJEJxTZZKVpgLkjrrHvTCFji/QIAmpkJll
	HdUGSu9OR1gXW11uw+Yfxd1ZGnphHEHg3Q2KOQLnmoj56cXjZQ4e1/M3gRq8KEwatMj84x3YWHrlP
	InHajkkjX2ovjtIz25T159gfot16BFxQn9ZpXAswFFnU5FyT/kSr52SfSlvoDYCBMZWActIjskrOx
	Myn0K1y2cFyjPL5Cs41VVCD+5JwcgCt3rcBJAXiJSYhw4EPpNjJVAl5Lfk9tUwtI3aCe0GVk0N3NB
	lmEVvrRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMfM-0000000DZ8r-1529;
	Wed, 23 Dec 2026 13:46:04 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMfJ-0000000DZ8X-32nx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 13:46:03 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCaOgq1459447
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 13:46:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=U3e5Dbj/zqgQNTQLPezCf9ZK
	b6zxL7GCfL5fecP3dEE=; b=OU3czHt8NhLqUCTlzmgrtddDshBEbByP3SeBx/kt
	3qsP3tIekYFuczKJXd7FFjTOQ7IOMwRnUb6ouep2PYVMklAfvR7MdF4AHldOPMGm
	Kib9VlOsyeSCKND0ckwuHVuN1EE/iEc0TtRvAosz9jMOVWTfd7+N5KeHGvCRyRf9
	NhrUY07u+or1SSGs9TT9DD3zpGAQ8gKlnaIzHROKFU5XEsjNe4lom0KE/LoTWMd2
	EdRGmqDhxMnJa4d85bRaRXfftdXGNUxxl73xQD4mrRZLwrwG9lEOR4vrYKLW5fzD
	E3enikSjw+ir76w+ELL5+SUx8UlSnwXhyMLs0CBXOI1Evg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcegx7f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 13:46:00 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-953c4593936so363230285a.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 05:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798033560; x=1798638360; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U3e5Dbj/zqgQNTQLPezCf9ZKb6zxL7GCfL5fecP3dEE=;
        b=apEQLqzz9GFWxLdy/AGSE5QxVAcDk6OqASIIqB06FxujWV2ZDXAZfCVzN/A5FwAVrL
         5gCo9Nvofext3DMloiaCv+Ux4jpYJWn77oI+07fsvbL/S4wgI7muyeEYBRmaPGpI6Gn2
         EiMwDHOVxglC7jxVlnqI40PAUSMFDKWOspb1CcD+ckEO1pjEcDK3DOnYao0Aag9gZ6SH
         Ebk8iSjVy/QLlFJ+E144qisF4ag3+j43hTWNTueig7ONKm5bAK+klQ57q7zjPfqw+Jxr
         1JTY/Pkl2HZfg+vb+n0+CVpN71Ox8dYYYxmpPBqa8QJOXdSX6aC11R/6ntcBardUQBSb
         Apjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033560; x=1798638360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U3e5Dbj/zqgQNTQLPezCf9ZKb6zxL7GCfL5fecP3dEE=;
        b=qw1skHyBnmG4LSck+F4TpDx/ofRnZ8isq9xbBA1bhK/IPIalkzmA1L+OWH62xQDV2q
         EnR7mMXyT6W2O+VLpDgnWA7vGLAQWPvDOWylLt1+vN38ljirkcxUyaSi2TwFByv/oLV7
         9RhdxWj0nlBChoJU1UXd4BI7EjYbLQDxInOUPKdsLZ+7hGvR5JuU/fhnYeB/gJuApTTc
         vXYYGaW/ktLi3WQrUvlVHRWDS1uIC6XXsz1gjHMPpT8IIsyIEwhiVHm64Ucwc1pOYUpZ
         HhNILcsXZG9NwMWFOhbaX5NB01TCvkpQJb549F26iNGyZEHBaoKq4rgGPxeSKefCc7UQ
         UgAA==
X-Forwarded-Encrypted: i=1; AL+hErETfxMkSWhglCMFvhXN4f8z8IGvSfpKJ7g9KVzB6FJ4OR1mKGoaGiQf6nGEU0QRm3YPI6KNCAyFuxa5SqSuuJ0W@lists.infradead.org
X-Gm-Message-State: AB4q+uFIYSFpShRhddAl/jiTAWLOLrr8xhLAUflrNJPuv3hPb8OaJgxr
	8ubJC89BJn53AOnxv2ITZ2/j5LAADGTm0fTt7+s9bWzrekhkhjobbu+OpRoOXnviWOpfYj1987a
	uS8qNri6VOg5/zdWo2dDgonos7usUme0fbx+feqv0KpXOxCGyNWzEADbFLzT5idmPWvKE1kkz1Z
	FvPQ==
X-Gm-Gg: AZFdTZcUtHTyEZl2cLOrvV4eCma6LW82kOG/eNaBohnivd/wZfys+N/Ms7UAzIkB30Y
	eg4sJM05/mut8NyWDcpDLj+CqXv3zT+9iIqB9wnjXxhVCGkaUn36Uyp9nCeefkBsFRR2+XohwVG
	Pu8mkFigCB0UOHL7nPBXfRCleU8ORcfWJ/d8/6inJLgvKKvDlRjyORLpY9S8H2U28wm/CN6IS/5
	75Aejnm2r/vhGglgNo0Q5eTV7h8F8o2o7Bp7cAcbD3coiDoeA/DNQnKOXvbsE9P6um7KVgzDqD3
	Dtlq+d42NUynbeKV0bwtJKdiEkxBbRLkZ3Vn8I7UCkiF127QvmGXgZ4UcvSpArbSd1fT0WBh1Q7
	ijDQB8Aju+u/wFtpM7ADz19OuNa5ZO7rzPvzxH0DPt7oDArNlg3mljm2Pt8/aKjTiyldQNXS+DJ
	Vr+jt65lt81/6PH9QEgvBgEgiDilU4VVVGUAPy+gFNv+HpDjA5mdSAdG9yD/kinfy7eed7pJ6Q
X-Received: by 2002:a05:620a:45ab:b0:949:615d:c79e with SMTP id af79cd13be357-9562be12230mr1007654985a.53.1798033559776;
        Wed, 23 Dec 2026 05:45:59 -0800 (PST)
X-Received: by 2002:a05:620a:45ab:b0:949:615d:c79e with SMTP id af79cd13be357-9562be12230mr1007647785a.53.1798033559237;
        Wed, 23 Dec 2026 05:45:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada1c7esm31816711fa.8.2026.12.23.05.45.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:45:56 -0800 (PST)
Date: Wed, 23 Dec 2026 15:45:54 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: EMCP333 <emcp@enser.io>
Cc: robin.clark@oss.qualcomm.com, will@kernel.org, robin.murphy@arm.com,
        joro@8bytes.org, alex@shazbot.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, sboyd@kernel.org,
        bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, ulfh@kernel.org,
        luca.weiss@fairphone.com, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        m.szczepaniak.000@gmail.com
Subject: Re: [PATCH v2 00/18] iommu/qcom: implement support for instances on
 MSM8974
Message-ID: <nfasbkd2ntcfafyegafovkctwozkxyxih7r4dznfq4ygnenw5l@2alxhwaks5bj>
References: <CAOY-3nA_eWKTXwdg2pGTOygFbOgfAgQeLeyVeXLG8C-tSp73Dg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOY-3nA_eWKTXwdg2pGTOygFbOgfAgQeLeyVeXLG8C-tSp73Dg@mail.gmail.com>
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2bd098 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=URf5bIb_Zgx59AVafXUA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: ada3I1Z4eTl1KC7WRBJpB-DGnwxvfJ-f
X-Proofpoint-GUID: ada3I1Z4eTl1KC7WRBJpB-DGnwxvfJ-f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1MiBTYWx0ZWRfX1LTQjLP3LnU0
 izoVeME5jrrUyRGIO/F6k1a1nmS6MLbnJMFHZsWgwMjt3Bj73E+aVrelBDrYknlbMA5PIowmx4t
 KEriUUdUdf4h8+BbdvsxQJzFGDhbRhw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1MiBTYWx0ZWRfX70b318xkZgU4
 JebiuHuwuL43sT/GE/UJkyOz6Dp1zBChAVnpd6ZsoZzwz9/dqIK7Mj7D3Qy1hDRpM6KBnXcfQ6G
 X5+I6+FDXNI4d3MTD64EtS3xolWr+BFZBDGx2ZDojGT1lvkjS0lj2VeA5mFS8aHmw523onTQwqc
 cGaUNgPrGYEQSpowdaSVweJ+OP9q5IO4MK/z3vU2JMHpyhMLIWgQbMxMdjJcAHmt3gH4HKaHXSB
 4rYmMYKfHy70c4nWudZ3qgZpqCgedezCnEgZca8/JrQ6rYq4S/vwMNtdRLHIiHsJrjauqSvXigi
 piFkWi0jfBqEam1S0mD5hnSbxOoSVVkr3e+pFdrgs3jPjySPVdZaIR6FcM1r7uuVvPeYbhIBkcs
 eI/FKWnWc8u+4zWExCAMVcJL/1k22qFPs+9Bq/N9lXiFqPZnnjgAhCwTagBWw0YuYnlIKjYJTUU
 pAlwUKaqsRdR1l914+w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230052
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_054601_883246_FD2D957B 
X-CRM114-Status: GOOD (  24.15  )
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 04:08:06PM -0800, EMCP333 wrote:
> Hi Dmitry,
> 
> I tested v2 of this series [1] on an LG Nexus 5 (MSM8974 v2.2, A330)
> with next-20261221, your a3xx CP series v2, the GPU enabled in the
> hammerhead DT, and some unrelated Nexus 5 fixes.

Thanks for the test.

> 
> Display works: the DSI panel comes up with fbcon and a Wayland
> session, and it survives s2idle (with an mdp5 resume fix, sent
> separately).
> 
> The GPU works through its SMMU, but hangs under load. 30 second rounds
> of glmark2-es2-wayland at 800x600:
> 
>   glmark2, autosuspend delay 500 ms:          0 of 4 rounds hung
>   glmark2 + mpv, autosuspend delay 500 ms:    1 of 4 (1 hang)
>   glmark2 + mpv, autosuspend delay 66 ms:     2 of 4 (3 hangs)
> 
> The GPU SMMU reported faults on two occasions, each followed by a hang
> 3 to 5 s later. The first one:
> 
>   [ 1142.074228] *** fault: iova=         6fefc00, flags=0
>   [ 1142.074285] *** fault: iova=         6df9640, flags=0
>   [ 1144.944635] hangcheck detected gpu lockup rb 0!

Please make sure that you use the latest Mesa, there have been several
important fixes for a3xx in the last few months.

> 
> The other two hangs came within 12 s of the second of these, with no
> new fault. After each recovery, adreno_idle times out:
> 
>   timeout waiting to drain ringbuffer 0 rptr/wptr = 0/1682
> 
> Runtime PM seems to make this more likely, but is not required. In
> earlier runs without the a3xx series, 6 of 10 rounds hung at 66 ms and
> 0 of 16 with power/control=on, but another boot with power/control=on
> hung twice without the GPU ever having been runtime suspended.

Interesting, I'll try taking a look.

> 
> I have not found out why the GPU accesses these addresses. I can test
> patches or collect more logs.
> 
> [1] https://lore.kernel.org/r/20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com
> 
> Thanks,
> Erik

-- 
With best wishes
Dmitry

