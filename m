Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B476606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wSQfrOvu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jz2Qx31N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AkYTOKyk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=; b=wSQfrOvuciNzm/
	J/FUyHxTln4r8vwud6bfIJWZEVlxtZVlam9P2Sl1sz2e0FykiUzOdE8pHugL2aJHlmVwMmNmhS18A
	EfToe4cy9CtFhYmPNWeYc8M5OqwKLn9m7trD2fq3ykA/mu5d7EA2w3WMla0EB4GNIX1uPF/HP2K7W
	bSqsvNGRPdIvDP6xGP2Ec9ioIntVSDsEQITbKSf5N1h468Q65TOzDJWSTfYpBF7jKX73/sLq9dnve
	NNAcFdW0ZAGBF+14dqUkyoXck9KhZ01LLEWhVDXGt3QoOBuQLRg4AyBqBJu2/pmgG+wiprpUElJbD
	j6irhTl4+tzptILwMzyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfx50-0000000AObQ-0Mwd;
	Tue, 22 Dec 2026 10:26:50 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfx4x-0000000AOat-1a2q
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 10:26:48 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BNN33260326
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 10:26:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=; b=Jz2Qx31NlmXuz1Ho
	OoSmVJFRJskmXKghERJZ54wEVGq0ugIW0tshCU2rgBVsdd+wFuXE+EPZeRSsT0wh
	VSp/mU7Sf18wvK+a8ri6h7WkjqtyyuHNVGflgAF1+aKwDvOYIwdVQ5a+vlxa/buQ
	bA4zeEzzsevjxhJvqRSeBnjnxzyQm+K2hbPkdXv7WxxiwevuXjjx7NGQswwdOU1e
	yz53ADMQMiO8tp9uG1mA8sEZ1frd5Dk0wdWbJt16ZeK7cY3LjBK3ktwh1t8TLmuS
	hxKZFvk5mCABZkHp/pRypUuxQOawwnTQR4C4NqNTLJrdprw2p3WPoSRPawie1C3G
	4R8okg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbugabxb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 10:26:46 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f59742e5d1so7309395ad.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 02:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797935205; x=1798540005; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=;
        b=AkYTOKykytILo6Sy/dvvEn3CYZcJipdMQbwo4WHJFBzgQII1uZfoW+8vuSww2oruwP
         K3hgUEv1pRwES2uSlV8B1v6RKxkP5L2ug3STSNITphn13gSLz6Op/o8ZFuFIJ/cJd0tR
         3grG95ZZyr61BnuRm26BYetwfzmJq91gNMaBgKVljRGxOYDaQEQBvy8Ga2ddv2FMwgU2
         mMo///DlA23QWxptBpyMBStXRLssuUBrQwnIxVIA+R4Tnn57CBjoBGuVNIQssmG+4jnH
         GwPsjnBkDl/sybgUBhcWHVp+sZ/IdGu3Sv7gEce4FleaK0hKgP2Tw+VOPobuy2ThteGO
         c9mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935205; x=1798540005;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=;
        b=V9Iiy6NwQK6ScsagfsuCvEXPrGPp17dYXSx5yzi0VFnoWYdyaSFuOHFnOh2Rcdf2p0
         tFqPUlCEg6q+3EGhaf3gRgIeLqrePKUD3SMRr/Zzg1Ny0ot9d+zPI2UflvnTX9W9iADn
         Ct+TA3/cLzdJJkC8x24P51374/IJe7ymVBvqy/JvvK7tW0DD0wrJYHssD3lvxfJxdl78
         Ar7F30jLCrcDvX+Afhvr/uVds5SqcJA269OyMoEusig8wHCbEbH3E0a2tRGA+cZVEmNM
         ICwE+yQr4X7jO1FrYGy7lJBr+KSACmbd54v6bhRT2R3hTz39S8K4dF77Y3xwus00RGRc
         d3Wg==
X-Forwarded-Encrypted: i=1; AL+hErH4lHrH7ikrQ6bpTgc0yoXUra6FcYGmYWYkmd04vFGKj8dV2JflIkTPiJdxqilUjJjMQ0EVRV6DouWJBFkeDL+K@lists.infradead.org
X-Gm-Message-State: AB4q+uHmEGHFItD77+evMqZWvRs9o69G8BTGlXWKcbvo2rvteWfQ7ePg
	M+etYxh/sBZfntDDnM0ZgiDPnf3j1vbdn6l861DtvCDwBRUPwZEvFq3zDrEq8DQ1gNyF8gaygPN
	EFPiFVkMlb80YYS998FfMjlL44hZfYKtb47lWBR7QDK4ZQfe9gOfEcPJVZ/PZcFRHd3UqWGCC2p
	Zncg==
X-Gm-Gg: AZFdTZcinzuMUJwtu2GIjNwBGy42Q4yWQLbBSEbEASKunmQazlI1G8JS+1UyKZXQa8n
	z/DjQObO9uigIaH+Pe1K1d1qXHVRFYRC2lsQvC3osREFSQc7tqsExgVnCdOBUCIwmTQTM1OZ3e+
	nnOtVSRslzfqUnpYZJkY+prBbRi4TkP3ujnpY6IqA7eSGhc2XnHF54zqA5+linEX6AaoPRxoEQ+
	CuBwOKJ0x9FkpcgL0Ge8z3tPVewMjEGcUA0xoiPkii3XbSAoRJQ8hE6HxKhQ2BkZ79e9PPzXZUd
	PNel+tx8f+lZT8hnmV3KsnNoshc1uyHP4E0bJ7JBjYMEmdpNZhHUmJHFwvlZ/gkjIjiKLN3cEq6
	R4YK0GkBnw50bh7cfpm9EqAkHIQmOwksoDStSiQHW81QLUehMbhFWK5LT6bummMCqXQJPTpvnRq
	QfJ2ckIoEj7mX8Urv8vWQ=
X-Received: by 2002:a17:902:d551:b0:2f5:9eff:3ed1 with SMTP id d9443c01a7336-2f77230e609mr13728995ad.57.1797935205296;
        Tue, 22 Dec 2026 02:26:45 -0800 (PST)
X-Received: by 2002:a17:902:d551:b0:2f5:9eff:3ed1 with SMTP id d9443c01a7336-2f77230e609mr13728625ad.57.1797935204776;
        Tue, 22 Dec 2026 02:26:44 -0800 (PST)
Received: from [192.168.29.252] ([49.37.100.177])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51a6e5sm66654615ad.55.2026.12.22.02.26.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:26:44 -0800 (PST)
Message-ID: <b13e28a9-5b10-484e-8dbc-826dae7cd09e@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 15:56:32 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 00/12] KVM: arm64: CCA: Prepare Realm memory management
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org,
        kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
        Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
        Oliver Upton <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu
 <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun <alpergun@google.com>,
        "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>,
        Emi Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju <enju.kohei@fujitsu.com>,
        Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>,
        lokanadha.r@oss.qualcomm.com
References: <20261216161749.161009-1-steven.price@arm.com>
Content-Language: en-US
From: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>
In-Reply-To: <20261216161749.161009-1-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: crU4Z4Uku_HtjX1PNzFOiFspg9cO2UzC
X-Proofpoint-ORIG-GUID: crU4Z4Uku_HtjX1PNzFOiFspg9cO2UzC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNSBTYWx0ZWRfXzIl7YeJ8tmaA
 Scbq8Vmf2vinvSjZKSz3YJTcOCXtr9nJETN3os55SD+YKovOx6dW7PmWOQDhUd8oXfa44sDSQSg
 3pTIn5dRBqUrS859OBiyA7Plbhs6Nlo=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a5066 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Cmwc0JzzMSWl/HcFgLb0WQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=7CQSdrXTAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=MBirfsQ9oNs_yyUvCO0A:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNSBTYWx0ZWRfX7+Pl6/iwo9bE
 nmcXtC6LK5fiQC3C5uX5RRqxmtQJAWenhd6+5kPcpYPacEGbOFS4zuRoyM0BscgVBXSkC2wmsIs
 iXe4O6NXKB9zgxfZpITwI5Zv0nzUkWU8EZ3pSCvYaDnihykNhJL4c2LflA+37XBkpWCGpnLWQkp
 BrwltCqgHup2VkW4hUX0Qd0AcT6bhFIkeOY4WsBEOS6BybknzyTKj/HwhJVgYnjHzMU9PCaN7BP
 OY3Ag4x4p4URTAidINHouTD2SWin+a3th8jnLZcf/ceSZcnPhS36IqP16LgYvXuwsKiL8lT/HLI
 A8I3T6izy5D64VQZV+V/NyvTDBxBb+Dxy/wgCGupax+LQnrkbWl6r03NEW423U9y7UVv0aL416H
 Zp8nfODEgrCAPVMn+XrFXOUmiQ4I3jXk4WMA+8lHkiUalmF9sID7TDK8cDhMjERHcBfGu40Hleg
 +zJASPkGeFy+bSIMdUg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220025
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_022647_427902_074A167B 
X-CRM114-Status: GOOD (  18.33  )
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hi Steven,

On 16-12-2026 21:47, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions. Because of the changes to the teardown paths I
> haven't kept the Tested-by tags and I'd appreciate it if you could double
> check everything still works.
> 
> The first patch is new and rejects unexpected stage-2 access-flag faults
> for both pKVM and CCA Realms. The remaining patches introduce internal
> Realm VM state, prepare Realm stage-2 setup and teardown, and provide
> RTT mapping and invalidation helpers.  Realm memslots are restricted to
> the lower half of the IPA space because the protected and shared halves
> alias each other. The final patch connects the helpers to KVM's stage-2
> MMU operations.
> 
> This is the memory management portion of the larger Realm host series.
> Realm descriptor creation, REC entry and exit, activation, and the new
> uAPI follow in the integration stack. This series alone does not enable
> Realm creation.
> 
> The integration branch [2] includes Realm creation, REC entry and exit,
> and the remaining host support on top of this series. The MM branch [3]
> contains just this series.
[snip]

We tested the v8 integration branch [1] on our internal virtual platform
and successfully booted Realm VMs using both kvmtool [2] and QEMU [3].

We also ran the kvm-unit-tests [4] against the integration branch. All
applicable tests passed, except Realm PMUv3, which remains unsupported
due to a known RMM limitation. This is expected.

[1] https://gitlab.arm.com/linux-arm/linux-cca
     branch: cca-host-mm/v8/integration
[2] https://gitlab.arm.com/linux-arm/kvmtool-cca.git
     tag: cca-kvm-v20
[3] https://lore.kernel.org/all/20261109223110.1619504-1-mathieu.poirier@linaro.org/
[4] https://gitlab.arm.com/linux-arm/kvm-unit-tests-cca.git
     branch: cca/v4

For this series, feel free to add:
Tested-by: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>


Thanks,
Abhishek

