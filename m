Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED7B606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bhBw3vSa;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OIEt0g9m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VqQM4M9M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=; b=bhBw3vSa7bdoAv
	gl68pFKKAO+k9Xg8/z0R6/obVNkHFUgae7QDScgOpqvKbs34+DMQfHJXdRUfL9uGWOr/K0/4cD9hH
	WyACqARCWjK53t+3NsmdlpX0/FBSC6twVDu4PC2RVSMy24N16aq8YL5g9lt8H2slZUIJpm2CHa6DS
	Hr/WngJBPyD9OCumyXflym/tMTB6FVpRz0PMntveyxRJCx984DxHqJ+DgGmolGn8PAeRkD8eR3DYq
	/Mc5o5+i2vxKQzWdmeZxdwGeKGRwI+DUNqA2WGvr9m2WX84zef48XJjXvDFk97ShGaOnHRahbofjq
	y36CAprcUD9OeehcPSbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy2G-00000003zUF-3nT2;
	Mon, 30 Nov 2026 09:51:00 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy1I-00000003z9u-0FoV
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:50:01 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Uo602283343
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:49:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=; b=OIEt0g9mXnn2dJE4
	k3omR7l0urXU9VVwrFx/0zTPCGkunyrPXduDtHO+zSWd/NrXJQGDfAVL/pALjMXI
	3xiKlr9Lhgb5gI06M3iKOWQ4Znwl5Z7T4307Ci1+neAhhDBPuVTVhDcMB0mfop61
	kcUKm/6DZonXbAHGA2Gvjz3ADmLf5/5khjTtjbpJEAkUJROvUnsvvb57ESS7hnIX
	In7ykv3pe/QZINZiySBDugaBfCW8CQ0V8H1BuzHnU4htLy0kvYhCoQmM71QaaZP1
	ejrmKt3C9x5VQjHWlIeXaT4g59HxGhL3rzC/cJ+7OPlUecAJJLMk76bYgFQd7p3j
	3Emo9w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndrbqp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:49:59 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55c4997063aso28235651cf.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:49:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032198; x=1796636998; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=;
        b=VqQM4M9MP7OeoxUnO2zLuXQGQQEsTC1GM1rcpEQ4h1dXVP0eFNfLuWo2jRV2oEn+Na
         eLqggFuawGK2N2ztdQA3U09XJDi25gJ0AdQN8bXb0dNV8e6ymXCyzzl6pLGBVQKvL2u6
         xWyGhY6/J4EtrTENPfb/npjhvrfYscm5u9Vd3zFkCvrlzEk4b/X2ZnPc5epqZ9t6yclT
         2z37YUdmxMRkKHuL1vATTks7PBCygWyaCiOj94IHTjcYlQH0VocPM5seB4fqa/evmpWk
         mZNeOlxVtx/yIWv39MrQ/lcD9w9RrSSLGWmsU+wbSoEp4bBQtrxEtXa/u4Fq0WkvVarc
         HI0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032198; x=1796636998;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=;
        b=2pX6x1kfgo9ROaeDqMz5JP/f1yVZOX1PJ7qPysITwS5vFKT5Ni5KVfAnjgVFXghqAG
         Hug9Wu1Q+EIW3yKMgkf2nxB0uvsCSi9LUxDgTc3zDnghBWXmSsb4A52qmQH6CVugwaVF
         GTRgZW22hx3lRAks3YAInzyCjXB4nIEAdFSmQARBcu1YpBMjNk6Tp7GSKxe7wvJGVtaG
         kUKL134CbW9zKS0794TT8vUQofb8BuAvudkD/Fmf9IZFWInpmoHy6MCq0GvCw4XZCfGm
         JUwwMOQHnG6rxafnK8s71p3KNARwXhFfgbiZLed0AqDiHQw+gwIoVY1hW1Y0nM4X5y2K
         MmHg==
X-Gm-Message-State: APuU4Z8eNZ5tJF0/pMswFo1do5yi44++QHWIpVAcho6Q5eYHE4nwEDu2
	TF5Ybie61kYH/w88/1PH6Sgpc3AlYxQwJer1HUNXS3zAwqyjcdT1Er8m+WZ+vlKBZebKlM22zEJ
	9hrKM/YjSfXRmOfPeU1AhDHlAUnjeGJaWzY1nLflvmSi/62yreYOKmQXdyuhZVE8tJzozPz5bCa
	7/eg==
X-Gm-Gg: AZFdTZe+f6Y2V8ujK89pmClxlX9LEcgBP3BbToaHArt56ph8HQ0bVDpAoWxnQGsb8wX
	eXgM7VlW16/GBeKtI+k35nQd70elodcbOmK9ue+/klqAev/bFp0pUyjli0/ZAahaR9Res3TkKQT
	IdURCi868IGjDhewm+tdotFNxKpwnqSy4mxEMNuSP9yk3FiEuu6gDq91XQ4ADi7L/pm95mMEN92
	UsRZ5Ew6Jit8NfTupjEkJ4U6pXZi/n5W8wHMIlxPArQvi72+K0iTQGCq8n5hrWch7V2mGjn0UIn
	hKNNhzB01BThKUhzIseXCHkQUC+jR40ed6lcVNUL4rTIuACyCqTlGi8RJqcZYABfzyB90v7rFpB
	+pifsXLqQ/9rRxuC725p5sYxTO2IrvFlTVL1pLIzdVUm//NOCvlDYIm9XHpLQezWsEYidLIc=
X-Received: by 2002:a05:622a:e411:10b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55d769e8959mr553550601cf.3.1796032198514;
        Mon, 30 Nov 2026 01:49:58 -0800 (PST)
X-Received: by 2002:a05:622a:e411:10b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55d769e8959mr553550401cf.3.1796032198125;
        Mon, 30 Nov 2026 01:49:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm159169766b.32.2026.11.30.01.49.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:57 -0800 (PST)
Message-ID: <34b51907-f875-4445-ae33-ca4e1d4c8a46@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 10/20] arm64: dts: qcom: sc8180x: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-10-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-10-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d46c7 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=DZhV75aefbaiF617SlkA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: NwQA-azAUBKrA4olb3pP2yQljio0gqit
X-Proofpoint-ORIG-GUID: NwQA-azAUBKrA4olb3pP2yQljio0gqit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX637ZM5U5zHoq
 MXhVhaEJEFPv+nGr6Cu/sWN1t6rAsrzXeSH73i7tvsO3YmpsCctY4YGVPsrf98jYlm56y31D6N5
 zvgWRYcrlnD2lHKfWSIR/Bc2fJt0uXM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX8aIHoQeWPJwn
 JKqF4BQhJvI77tFTMvFya+rfZK96//ILIATQ/K6Y8hNUq5hji8Udl+gE+pEFfmegpXkjSH4q0sU
 r4/W3tKb6YfqGyEIT4OZc844Nf7KrQ+LYiswHgHmL9U1sxCTyQeBODD3d0kAV0QtUdyi+ZjhxkI
 jCRlXgDUjogXIb8e3L4YP+Y4zeCeH7wk7+By+VLDAnuSA1HVBGQmBxCyAVMpC9Hi16Dlj2Sh7jM
 wyIbr1suCL8DAn/E3lmII+AWIueiFS6AMik5IUIsllM9mD0uvKooQ9wL72VAF+AyC2ep2BanK1j
 Az0tiQBCvaVk8/G34p/ApxX17jpKg/mmwRgV1nXNlMfekAw21qjBYriSLlATsR0hJKyWVvQjs2A
 m1KHQwaoGGnFH7jAF4F2qA0+MmBu+cYbBbgZrv5exiKw4FabLONvstbfzuuyruTAQBPEkNJxEIJ
 qF0hJxT4vj8ONPMBU3w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_015000_114952_84BDBA0E 
X-CRM114-Status: GOOD (  10.86  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SC8180x the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

