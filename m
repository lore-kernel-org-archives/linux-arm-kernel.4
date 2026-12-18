Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12AA0606A683
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QEGgSgZa;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mjKC7cPL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TdfxSVfX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6sKC3o5YN0n7LokdpqX+PmgkKHDlA/EVfMCDAySO32Y=; b=QEGgSgZauF/hqUbmdX9YLA82Ri
	g+ePcdi5/ljGI/eMQSh/eoTclJjFqdsmrtNaGi/Mb9Fe6mVYAoBWHw+f+5ibjZ+gUBNeiIJ/Peg36
	HJX6YUPTqh/81/QmnuBuoHKCJ+Gb6LNf1buaMJZEw1h/eto3Cra5y4wZvRmezM4LLxhwbExvuxL/Q
	dRnN9ID0qDqIVU5DqwqrUtQrluBkcLJNwalF0Qk6ZsJtB3XtqUQ1mWhv5+1ZNjtWyUizV/GECz0B3
	aa8tQ9muyyP51jjfNBrCQzR/6+MjZvJPcGLXMyB79QRnNzUNYHz+NA6AatCeGq9aCO9rlo6GHbo7h
	9gTg1oyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTLI-00000001brK-3vMZ;
	Fri, 18 Dec 2026 08:29:32 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTLD-00000001bqI-1dmj
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 08:29:30 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8GK2015400
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:29:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=6sKC3o5YN0n7LokdpqX+Pmgk
	KHDlA/EVfMCDAySO32Y=; b=mjKC7cPLm+6jQy129Ewf+9beiRbzmN2qM4l4wQGC
	T4wVTVRi/2rdj51aNam096dy9O60IJ0YiYjyPnHtxRzmP87aW2qHkppvEmoO/Rb/
	68fQxiV/mVY8zYbfvxKr5kbiJDQ6G1ZYp+eLZQ9BDch7iberpbzUny8WlqV6QaUz
	Y7NXG1ZUkPBRw4kQA0ZKHjFiVoI1k1WzSxnXo2iI6V5M9Ade+KWT2sRryYZ4FWOt
	KpLGvLyFUpfEamW0+y+vY3+zm18WijE1hEPiVIu0Zly+r4t/w2cj8whOdd27Fhcp
	GC/eNVNpPBqoZ2AfoJ36evnPATy1PfCJgwxf7t537WhWpA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aaqqp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:29:26 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9243bd38af6so42236706d6.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 00:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582566; x=1798187366; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6sKC3o5YN0n7LokdpqX+PmgkKHDlA/EVfMCDAySO32Y=;
        b=TdfxSVfXXGyYr1MT2I8g/j93r1J753DuU60qxeIBV7xlRdEpqp3C71B3aEXeBBgp+E
         nPwfTeQS49pfDt3MhEq+e1IXZLacKBDB6vlPI325dhLEFY603P7/skwqfB7wgLRCFmq1
         TOHGYFrBRuSpgG2O7Zp6hUzaf5UtZLyd+NBUwLMGZx9fl3scLLwhThu8S1A9UIn3NNEN
         vrho3fiAUFP4CgDJqXF3/3hhaFSDrIZkl0+oTfJeEzjUw/+k50OsblM0/IbAtS3MV4Bc
         UjfU7MydtP3ElPfeKb74bWEaZR7ttti9QI+fHRmtnqAI7y+YLemTbIrSacTirRrWR0Qo
         armQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582566; x=1798187366;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6sKC3o5YN0n7LokdpqX+PmgkKHDlA/EVfMCDAySO32Y=;
        b=YACQSGGbSlu5VvCizFxD4rRndZbbtNdonkfCw59dfF4+sXe0qZ08usjcbG2rU7XISJ
         JP+MT1XYOlkmFcd4DQtvEwGlmo4uxZ9xXyTLhJyaG8a/WEbRMp0fRU1nUFEEG1ZYoVjW
         M7sqof1e1VKjTo+7Bq/YN5U4ZhHkYoGbzPHKW3j3RvRHI8s7Kzd68rm9gWw4NokSBSpq
         kGqDAy1GKqKydzJFKZO31/0/2iIjSRy7Krf9YkS3eUCnKqDmnaJDtM4H7Yx8qFUUfEgL
         9lsqm4twv8qMfi8MtSQHqw+Qs+2vR/DgpO3KoKrbVPHWfmXKNg2SmRNUR58Asi2tDZRx
         Ctnw==
X-Forwarded-Encrypted: i=1; AL+hErHD0NAj+6vONAs56oVRTY+Y+ibh+r1A63gLeCrdhkV04dbArh3EZRxLJBYUz6mfM3ymTRSu81zcgQtzjv1K9We9@lists.infradead.org
X-Gm-Message-State: AB4q+uHoXp1Qz2yBXT9UnWqSSXUe+RmlezqoR7Ll+eMH1k/aOELowp3E
	NUHoEUftDogaxR61OKi3X3UMoNJZZ4dIXKK0D3BW3N5d843vF3Sm0o/LlIkdbqwrgCh1bWoxwdz
	cD1c9SMzI9IaGK0NG+e+e8/tMzrkeVDy0zt3RR8EuwEqsHCgKk3iJjzfP8ybmt/wPawHaKNNvzA
	bZJw==
X-Gm-Gg: AZFdTZdgz4Zsq0jVeRsTwVOBiY3dI3mt/Y1axu7WPHgRgurlRSmES1yM6sHwYRPhF+7
	3tWlfjQsIA9F/Hr4FzIyakUl50O+Erppx/tTYZ7l/HPXbKy6gEAU7QHUbNSKlmXY4k8W0kueeAV
	LfiYEun6LxLbAbe2kth0IYPNVF/GmLis12zSVwteWXvrC0K0FrNVjxN7txn7ubwTlS/Nsd76eBF
	CTAI/i4ZnN7YSoJiWRFN8/1oC+hoqVZlLAnZJDxb7hWOX0EY2OVGc3T61v2g8i4g0GSWc8drz3g
	tXhLuwMMFv9j61ik02HCRIHXyGdCctq6vcj+6B1NqO0CyF/gHB/GmjMlz0jsz9fu71GzViah/o4
	5vQ/WogTERBpZnijcAr/wAeH/AEbC5uzqbkEkvyLvcLXcB8SP8XRxJstFwGY60o/Er0nckzqWYh
	c=
X-Received: by 2002:a05:620a:4495:b0:94a:8bf:19b2 with SMTP id af79cd13be357-94f124d7b25mr929325685a.31.1797582565535;
        Fri, 18 Dec 2026 00:29:25 -0800 (PST)
X-Received: by 2002:a05:620a:4495:b0:94a:8bf:19b2 with SMTP id af79cd13be357-94f124d7b25mr929320285a.31.1797582564896;
        Fri, 18 Dec 2026 00:29:24 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm18322050f8f.33.2026.12.18.00.29.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:29:24 -0800 (PST)
Date: Fri, 18 Dec 2026 10:29:22 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 2/5] arm64: dts: qcom: sdm845: Describe the SLPI
 fastrpc compute banks
Message-ID: <5bdvvpzuydclpre7uc3tz7cxygsbpwqpdrxlhtgusdlodvuaxd@u5fwp3pzxevu>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24eee6 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=iBGRMNwyvt7ilxkz2F0A:9 a=CjuIK1q_8ugA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX+q+eD4b2Mog0
 k/NALdZr/eQf3Coy1HUzmlGR9F2YCxbRQHGZqLV4Ns4PVErO+IdxEGTqEiDLbopSGes2APt7jY2
 p78acTVtn//0Pf45N4tArIaeQUMdT7A=
X-Proofpoint-GUID: AsFNN45WhH42t-OUGL24s5_7Aet1o17T
X-Proofpoint-ORIG-GUID: AsFNN45WhH42t-OUGL24s5_7Aet1o17T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX1bnB+1l9Z/ug
 Eoynp7qrwj6uEKlLtq8uDSpwPbwo5bEZG9jJVMRROQFuzdOnS0vYWmaM1FWwe97UtUIL9baNA8U
 8sX0ZQU1ogoV76QgWY5l4UvDU7srs4Ut5wc839ev4f5QOfN4WiJht6gtlqnsJW5ijb7P5KIr07/
 Z0NXMRv0C0KmzQgKjA9gkQP/8bULz70+S+3va8DmAazZBz11eGg49jIS6gvP5Uc+woX5hS/VZyE
 HjzSf/zwbRQAZzdJg3u1y06Fksm6+/eElKQL1zcm80Y9R5Ey3ZHfxL9T2s471AVjdJryzEzA+VL
 R4bcrW2rAUV6fC+eB3Zk6RNGB2S/rEHFBs73Cb5MnMb0vSxKw/GVLGY7eDM5SjvIrtGOgcgA3FZ
 R1PtvDyGDvnqrdpe/rt/A8VB46CXSCsez0gUl56/gEb0871xgBFTwABo1ZFILOq2V1Y/ZUL+Ypp
 fgD0Ug41q7ZpB0Vm58A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_002929_795560_BAC4A3DB 
X-CRM114-Status: GOOD (  14.61  )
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-17 21:45:30, Dmitry Baryshkov wrote:
> The SLPI fastrpc node has a single compute bank with session ID 0 and
> no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
> That stream is owned by the hypervisor and only reaches memory assigned
> to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
> fault that resets the SoC.
> 
> The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
> IDs 1-3, the same layout as later SoCs. Describe them instead.
> 
> The fastrpc driver uses the reserved pool only for session 0, so drop
> it together with the VMIDs it was shared with, instead of handing 16 MiB
> to the remote VMs for nothing.
> 
> This depends on the SMMU driver offsetting the SLPI stream IOVAs.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

