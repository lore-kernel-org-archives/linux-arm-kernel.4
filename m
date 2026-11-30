Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF34606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s/yY+XLa;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IMtTuz0P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cofy4HFe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=; b=s/yY+XLaxmrMkh
	z87d+ewGzPxX3y+/N43WS7rF2IqcXNfRJgEoCtFEh6cEiQ6c3ttRrZy4ZxB1cQXHJ1KZX1uK8All2
	t83BbOOtjJhmh0YuuuRRD7pBTr1QI0zVtCfLCvW2cTibeb9WdqdM8wjij8AyDrJ4YBNy/953uj2kx
	abVeSmab+2uLvb0ERQQ0uTGmAVw4juiqrN8336BYOY4h1BYETu4gKQRUneK2wyLvPOxqKGk31XZM2
	IEjBEEQdayBOWHaXTbCpzrh/TsHmNJM4kDeVGLm+FvFliRVuO9y1sbvwbxS8z1yO+490BTDjzOkz7
	I3LxW3pzvQMh+Ocvszqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy11-00000003yyR-0Mdx;
	Mon, 30 Nov 2026 09:49:43 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy0d-00000003yoO-21Pr
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:49:20 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VA7B367315
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:49:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=; b=IMtTuz0PuZC1KaNm
	8lOf0zX6y/JWH90j5uuKqElfr0bgKQsZ9wBsNmmujd8oPXUGBnt+PZ+9w/+0MA3l
	FKCtil5DK/FLKyawDMoOZvzJ8BLPPGU9nT1Rlf/vq1EWFFuaGZrWHECwr6rliZVO
	Y87mreHpPhdfMJ1dLDf7Db3FdDBiyKlh3VHHVx454jjr02Q3w1+wYJR9RwrxKS8w
	MLrTtCmttKxHOggUE4mGMk7YAgzJn+mT/kmBjua9rAdnwEqUVlgtReDPHYe4txc6
	FZB9VmFwfLkTGPx35yA4DgjwHNhBn0KT8xMqqlQ+rI9zuyqNBiHg6WAMGa6UFfqV
	NH9esw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1sfmh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:49:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94964828890so94777385a.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032158; x=1796636958; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=;
        b=Cofy4HFe1SWKqALBRjVKkcJ2JZP2wOj72fwBbP8C5MQ9Qg6sfDX1/qbu4oGzP4YigF
         93yhkLkJPeU8fy2nF602WvH15D746MiS69QMpXOwGZr+FXaugA8zc1Rh4M9oZOj9vfQg
         taH/Fh6hekMENu+xGIrgXd1+tbVKlbMI97ScnLiPqOEON41RMQSmZuwEuER3/0m7iOwg
         co4EqKioGFoJMN6cjnW9u0dIXeHhL5a1OINFkQowtlIQNnv0Rs6tKgJw6V/w4Vfd3u5H
         9lbb+byGBcRsxjfsf3wD+iq7tT5D0viwkww5NvEx65Hs5ZpCGSBt9GPSfS/LLZkl+l79
         /7aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032158; x=1796636958;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImIioSQJsflNCXI8HT5EfMroA6yE0QXbWqEesBx81KI=;
        b=w6AAWowQRmFfjVx8PWWZ8q4tRCy+HhkdXfrW2b5o7/7xh3e5100bgcdmHtu5BixKNe
         gLFmFlBZBXBCf96/MQteImgMO7gO6v/E0uosjNSGdUGWVWrcPn+584Wt4BxWIzMJUHfs
         OP0laEHA670r5rveP62XmZvWyA98z9EkV8Ge2YJoo0yZpzLMmqkpa5ceU3znY0uSSeOa
         VvT0HIE8+vO5r3ukYDv32mrk9HjW+VpkugTfRkdqGm/bs+6sfbOpLmw1IJugkStfHX+q
         7o0d5UVo0pTQk0EnxdAxTvgBfJKWDpdMXGePDyI37fJT3WlKtB6NfasV7tSpD1b6I7Bk
         Ekqw==
X-Gm-Message-State: APuU4Z+arS6Di8Hpx+npDtHRGm4uqWdv3faHWuEsgOQnlb6ZjSBlafwy
	2He/Tcbv37kkvK2zdA8ht/BI2MJbfEGpb3n1IQWCrlV4irt9DvQzWV6mW2uJtERaBC9kN+2vocD
	CBrHCk+JGNuc5MHJEDs+yj+9Pbl94pb2D2grve1hAgDgvwwiI+mE1oo5zoJEDkHWKYo3ZqLVSK9
	ZBiawbemzWvw==
X-Gm-Gg: AZFdTZe8SnXYriFNoQ340j6ehnW9KYWK8EdHJQ4inlkdDmXvhUL42oxeTGv//Dp9gqd
	IXHjYtHO5mHooUnxgqRlIVoTJQwO5HlayBUyLrVwxc00BQ0sBsyiFmQWYuleAOox+VOEPwRbeTP
	a6dpI7wuFh48Yp7qpu4QXf5hny/O6HuoSjefOqnAT+S1sfvVgGelRLS+xED8PbmG2HPXIgJ8Dv7
	q4QJ8B6OCeWSseDlmPiLdBdnVDIk1hsl6eN9Z7LaFCVp57ym4Ld1rKD03yPb7jQ21l7BOU3nEH7
	V4osUnR0eHZRTrF9uGm/+KiDPgwIRSmFNJkH60r4hBSJUn2JK2uU6T6eU8vRjkN6w8teedsN11j
	MjPJ93AE7wnE8kUMmpGWWh0G1flgCdjT/eqbs1iv2mxW+T2QgB8iSfQ/lWWoVA/YtE08sNqo=
X-Received: by 2002:a05:620a:a8cc:10b0:939:8148:1e3d with SMTP id af79cd13be357-949ba891b7emr5366363285a.2.1796032157849;
        Mon, 30 Nov 2026 01:49:17 -0800 (PST)
X-Received: by 2002:a05:620a:a8cc:10b0:939:8148:1e3d with SMTP id af79cd13be357-949ba891b7emr5366360085a.2.1796032157376;
        Mon, 30 Nov 2026 01:49:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:16 -0800 (PST)
Message-ID: <1d0a932f-8f7c-4b45-961a-49fcd6ffa5ad@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 05/20] arm64: dts: qcom: monaco: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-5-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-5-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d469e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=qhVLKEijZB0Jjr3FI-kA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: p7t1GdsIA2hUajrrhxo7ebaWU-U5Swy0
X-Proofpoint-GUID: p7t1GdsIA2hUajrrhxo7ebaWU-U5Swy0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX/FQh/Kqx+kUG
 iNCmFEhIXAfks76rKBWP8YfSWA0tgiilB7SqrZoH+uTt3SQoN7yids0bQ/YzSSP6VmVacLdHbbB
 jHiRh/S47DGpPwP+aDBTC3xYyyLTvy7Sk51zma4jHS8XkzCqyfNWsEX/wwt+Iwqh06nt6/eXkLs
 DT6Jins5A1HgUutzCh6VdeoV9Ht1v/lGjo3AB0JnyI91i2kgEkN7YXGIr8kE/Dqz3tvE7wBzRzJ
 zOh9d5GPqA/a7nKRJthQZl91ZXRskmmRJZYuzu1pwnpxln+PYDSomeKSMfEoOVBRCi/3fxJEzcB
 cNISmQp+LUbJhbUmr6ETXB/iaHDppGHcEmgy+Oc1dfNXf15u0paPPcUiRNaqfoQA8ph7g6AXQeo
 E2GVW/1aSGgpJDWctE1A0tXLm0gxnmeAiqRD+QmM37MX7FAb1AHL10PX1TSonzdSQrDhwQffDUu
 xknImK+XJHmFTogIQkw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX74IoqOoLHxYz
 DvdCm2r+i+jaBXcJ5MO2AVYGecug/3jNjVL6EB4Z4rnWT27etvuiQM/+bTY9bSeeuj3p88zsBOw
 m0twZKy4kK8xCuAbRo4XawPz5pzLDOY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_014919_640591_36FA2CF6 
X-CRM114-Status: GOOD (  10.51  )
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
> On Monaco platforms, the Adreno SMMU requires a bandwidth vote on
> the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
> are accessible. Without this vote, the SMMU may become unreachable,
> leading to intermittent probe failures and runtime issues.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

