Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943E2606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B1P0O2fE;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNQAPTO6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AjuxlOc2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TSz5P0EPrJy7DPNUdw5LDIYP4A6/a94m82EYEPk8hJ0=; b=B1P0O2fEZP8ojy
	6P+T0mCFzWeNsNnmbefzgRyQqYVyNZEJQxgbcRbHhIh2EKo2dLzGeFv0NTTDxkl219y1LC88cZYDh
	geeqX6+KSygQFn4SVtZl7kArgEXnhnNglVMY+bQ+ibnPUlW9BE2uNW65vqTB5GaKh43W+w9a/zttU
	IffJUVXQ0LJprruWwhciSngvc/Diac5FDqMmyj9iWw7xaDl52z2t4h+gfFAwyNzGFgPnjj2b/cL6N
	w7br99RFsdoaesUGr+e4YXpkNNeMojdhY1ojRgCTk7BrOgC9rS0EPmn+zcj7y+VZDEvnxMXLrynA6
	5s/+F9af5NngTqRHYIyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy4J-000000040Bi-3O0q;
	Mon, 30 Nov 2026 09:53:07 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy38-00000003zrN-28Qk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:51:59 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UtkZ1721329
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:51:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TSz5P0EPrJy7DPNUdw5LDIYP4A6/a94m82EYEPk8hJ0=; b=hNQAPTO60Yz076sM
	qPu4Vx6SROkb2eWFNBM7cEK92y01vZsy+YiWi+lCyxl9EQUVWYy7B0XUMi9lKA4O
	gYZRUJbF9rA4ITgaKUAflSaO+GlctQWT/VAgNab4smVkeuuUWi3dKXOzoI864gWW
	nkTXvbu2ynEmCDB3hbog9Ucmoq4Rd5ddYVwW2+Uyzisp/Gee1O4zkclhRpF2QKZi
	ChugSj4FxnOfo5qWj+GkONSsJONmOWiRNrtnKIMskDe6KjeTd51QaYSoCnL7ey4p
	Tkjxdyh9JJgP5LenPyJt/2AaODOQSEpd5UQCL1BJuychK0EGa2+CzDkg0Xp0FxyE
	/PGKsQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfrjkr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:51:53 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495e11a684so48648085a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032313; x=1796637113; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TSz5P0EPrJy7DPNUdw5LDIYP4A6/a94m82EYEPk8hJ0=;
        b=AjuxlOc2/HyosVxIYy4HKV0L0Hwbb1jnGA1xBYCOWPpYPZFPYfca1NCc8ghl8GUT/r
         +ZHlhkKpNxtbrvfDOucb9ucMEhaN6Fn3d34yGmRPuRyaghgzKt1GdTf84JcearsiDCmo
         jjsfmfMkh3CjtVzwPJ4goS6CyKcpsBBAaakr3cOu+f+OU7TsN1z9AZEb0/MtSmgvM5Cg
         m09ZnqZXDZ/Jx5n8W3svs9XIN2m25J8it/egmkGhpOJ7yxHghUR9RcwPSBO+fwcg0VLd
         uKih9NOo5aK3c+YkLGECQPNSQNwWbU0YOBM6rThFBdwvFlFUZNTjG5ba6HFHKdgkp96T
         xqEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032313; x=1796637113;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TSz5P0EPrJy7DPNUdw5LDIYP4A6/a94m82EYEPk8hJ0=;
        b=OS9d8IZnNnK484KP5im9nGQYZ3MaC+7JdUlr+JotgeJVvQ1mqT5Z+iZ5JJvrvzeeVD
         Cv1G/ZRQsz+tlXoiIzfsPG2OmAEmxfVHRxjp9NH0fXfp0XoDH5SKsL8+xMykJ8MbWYXi
         KTdXa3Ji9N6IU97MMagiRihpa3zjGSAVoJukfR7Qh0qcr0bLTty1fmCJDcdtTrXJpwY4
         2g104Vvu5t41SBUoE7Wx7dyA0hVAmCQB8+ieTFvN6DgIDvpRlKjNwurNBy25sqH8GlfY
         oPLZ/P5RPJbq9YzV8KI2d5F0NQtQjXqWwJCRNq7jzLxsIr/n96MoxlsuP5Qf3nG7yePj
         mURg==
X-Gm-Message-State: APuU4Z9OTze7qQ2PR1/fo42LQURNmSwYYq75xFv57pfY2gtGgqmZYotp
	iyYnDgMrWeKzWMYmxwKpgUQI5wKuXUF95a/4XBTPZagrwDasG1nP4Qy1wnkEEvzZ47nAPgGwW9k
	LghgYxGBNlufvbzkDazYjQe58r7zPOIGwE4sLRy4nQofBSmX/SbKlIV+luiALY2HCDI6dLOW+EK
	ClQA==
X-Gm-Gg: AZFdTZeDoY3NY34WsphPZrxQEqhAT+qa298pucGI9QkMu1J75UI8IIBHqdopM/+via9
	K9/VkdR3mvtKng25MCVRh1iITUnY4cn6I0O4TmqMDYconVmqBuf2MfYQthQ+a/cD/1QDN+VgRad
	FO8xAvwg1qhlCivw0YDMqZeD8OccmfxFIBZZA36tg04YWjLvXxrYAil8AZ66aKANk9VcY5rzOkH
	uPdRHL+gprk02YLxg82D6zL6jkTAaXt9uiNiOy+aOvESbQHgPC3+qgIQPUxpVoAoZsb2EUQ1Y+x
	2OH0HopI/muNJZnH+RQY0RfyTWGlfHkRvtkiTItd3vrvrpUyknykubVdEuXNnnYjTWO0jaiK7Uo
	QvxCC/leYAVXbiHTrVtECokFiRpPf8TixyxDeZdAOJhwxN799djr/l2ICY1w1OA0t+w7DfJQ=
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5537380885a.0.1796032313009;
        Mon, 30 Nov 2026 01:51:53 -0800 (PST)
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5537378785a.0.1796032312534;
        Mon, 30 Nov 2026 01:51:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1124342566b.37.2026.11.30.01.51.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:51 -0800 (PST)
Message-ID: <52964fbf-74de-4f5f-9ba7-8eafee698458@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 20/20] arm64: dts: qcom: sar2130p: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-20-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-20-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXxFkfuSPN3bwo
 63zkW7X5iV+4B3FdcXo2uESgKvKHcJVVYPDK/iPKvk8AxFPsM8r0lt5h7Bca7609gi517qQdRUH
 2OEfeLOlbz+EZnrnafINAImnEoFrpVQ=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d4739 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=DAYPQi5bmq9KOONtfhAA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: Xi-GQXQJXKmQNqHhGZodzF3nYQhL-rVA
X-Proofpoint-GUID: Xi-GQXQJXKmQNqHhGZodzF3nYQhL-rVA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX6/k38k8/xpSL
 0iU57o8Y27J8W8O/Xu3LPfOFgBhIBxzTC38MwFXuoNKZPhRNhwfp2Yw/i8NhSebZUR20Qr7+9NT
 grCj8UkADh98lqMuIFD7pVMYWNS62iQSAG6fuqxQkDVXnEJhAE+kY9j4r7mWN2ZJdLbIy82iApy
 f3o72ovkX8OIDa1UC4U3mhPnljG0EgTm8GnGwjSt1TDLrE46D4lzgXDno0gPdjhmVZnn6u1F0ZZ
 3jW9JLIPawiiru1cm88xfkJbEc3mpqODmyMb9Rmx1OS+f/Xx1hVwNxNnr3BycYdUyVXlyqKXV5o
 lFzEveCVGaypd+yKzMCi2w/rL8+MPg87MdXGYpVQy3NxzZccoTGl9ZJ6sbarOvgle26fFRwVk8s
 zYO0MHoSq70LHkhbanRWqCx0gSkqtIhzycbBfnLz1M4E+VeOJS3hYRpgiC4orDy92tA8yXhEC5/
 5uoVzFrciRdGzenqRCQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_015154_566333_DC8DAF62 
X-CRM114-Status: GOOD (  11.05  )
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
> On SAR2130P the Adreno SMMU GPU TCU is a separate hardware block with a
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

