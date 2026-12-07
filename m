Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97C1606A339
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NWymPLXl;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dMcdei+h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bxe+flGO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/EwtwSryxWiygjgcIouNuCHJHEEmGOE2NuftAVhBgko=; b=NWymPLXlrYzv8d
	qhCK+LbsbPDaMV3HY3iroz/IcUkiC9JUsEDqt1LFuOTEejkzGpb9ny3/gRDDPR2i5/5JnuUODQ93Y
	qRLJ858OCfmWAL/jlNj8GIcykXZ5BeUmHINodLRNZnbkBwJO3drKG3e1ZPXKf8Bu1nyGE0fSBqNYR
	Bow/4VAnqVIMFjJpT69UOeKlXmgxU2CkYrIVbdQFKCZJcTiQGtwAb9Xq6123CrcFOA/r8f+ZNFQ1x
	+CnR0JSQsVvVEaZ6NJNk8NJv4gLKFjf5Ve6dy/CKnJM8nhmXkEobZsLCH5RbgOoXkovYZhzDWCi1d
	XLljy4THROUiECXQlH3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNJD-00000004J4U-3JUU;
	Mon, 07 Dec 2026 01:14:27 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNJB-00000004J3M-0h10
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 01:14:26 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B706iIE2776346
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 01:14:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/EwtwSryxWiygjgcIouNuCHJHEEmGOE2NuftAVhBgko=; b=dMcdei+huOGIx7jF
	dZZhb+z+RLOn976g0QHDj7oH9l1RbwT5U9s0TbTU/A+PMFQNPaasFdMwrkvXx6tl
	/ER46vj018AZoehyDXuMB54diU39z9i0eUq2d4fP0I2yqPUChQljBHWP9PdNrUzG
	4e5ICAZi+2loZ7680URsN8QiKXhgff0HxytlguY/bA2k7CsSOT+cCVH0+kQsomfu
	/m+V/aoVzvpPcXz2Yxb8k3GWVLB392LLQRmU7EnFSgcrc6Yg1kgabX4/3v4yNqH3
	Dn9NKcDSg5NyEnuxB0dLzwgG96s++sK0F6ohh+BVkgDL25HLdvvRn7xR46l5O6kE
	wVfZig==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmww00s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 01:14:23 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso2576650a91.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 17:14:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796606063; x=1797210863; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/EwtwSryxWiygjgcIouNuCHJHEEmGOE2NuftAVhBgko=;
        b=Bxe+flGOqXMPRlk/jRDf967q/78voC2aZrfwexO9BZX16RFKiyYJ24YeQ0dH+EjCIg
         loYRCeFs0EF5XnHGP+XX3H0Jv4868dzwtbhu5lwOpWJv0hphccXi5vffzDNCRkjH51Yi
         +CMlA3b7bOyEYt8mxff71n7OYbqDmhwvwytqBXAk+Q4tMWF+4l00ID3jwBfzRi2ElwqY
         b/TbBHG5aAn4CT4vDZbcEJ/exq2MB3y1K2sHcfBvpVQYsOdZS12SVA6+oUnKAec8dfnT
         u0VGzPfwvbTDVBz0r+3SaOwAYxJVoNbQfmBfyWEHgBE5a4ri/SRqbiTqhy0G8rMnzIEU
         4kag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606063; x=1797210863;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/EwtwSryxWiygjgcIouNuCHJHEEmGOE2NuftAVhBgko=;
        b=dTwcubnr7N8ccdwbRoidYim/9kNZpU6czQu332Bpn9SCQu5/uj8XThIPDH3j/JgDPu
         7ak7W0jrwSydtqqrqIpGs2fZLPjfO4v/l16mq6k94XhO4y5c8ncm6FdORoDgRmpwUxDN
         al9V2N1hJA3n+FDU4UXCA0NTogfu5l/saatQTiSWuXRYJqJg0hu4KK4TqSvTkbiaJjaR
         bjXK0+1JLgE4M56NyZ91IEEfwlyKLkI0ULjky1BiE8YYbbB0kYKVQrtyGKuoov/+p3Hm
         MriwfZ+exTPSK3v2I1ZEInwNo7zlqxhj0K0IiZJv5eBAlu6Ta4EwW3VuoCFJb7FVA7fl
         5HxQ==
X-Forwarded-Encrypted: i=1; AL+hErFUTJlFYV6yLygzxX35G72lFccEdvdIJOF95PQutPlI8gSTecYsqgcha7FfAFxhGZOzXzbbdvEIHU4GVb1BMTaY@lists.infradead.org
X-Gm-Message-State: AB4q+uFW8cTgNVbAuIKow6FzGe48ANY/unfWCyoeeBHXqHXR4QIWjh41
	gMLGQydtiWacJ1ixQ9BpaqNIG0OB/pW+eQm+CbRNov51A6D7yVqTCLsNsE8NAGoqTScCiOxUBCt
	fYVZiTIyw5BbBqBXE+ZICkQk2Dc6/YezJtkfzkGrdJfr+v4k2NbOg82+TJzjwFPicbdphtkVjkk
	3eVg==
X-Gm-Gg: AZFdTZepwuDRfnxCBO9/qXMUUPZyUyW8ydFWdynkcsX9o+r4Y0hSz/CKjBWeKbT9Vh+
	+sl2Gh/CcVwza6QE98shj7DoHhzMM/7dLtRn8Njy4xLYtEpIWoPqR0GS8vCvFaf01XEcubUEtt0
	UvqBFLAxJyRaRVSN+4Ov65Jp/x9B5bRzm0O37DMmwsfRikKzB0kwNLoyJAcOTRDrsyHlbVqzfyX
	HTCZkq04SULl/DJv+7N0ZXFx7SfV6o4ylRPBItTsKfjVjYQRDMJ4QhEmyh9wJAb40EJe+z+X0ID
	g748qbKBbwyAZ0WhQiHNaSjJmK2j4CJB3+NXkelgQ8rS7gupszuKvUi9d3mscFWEX491xd3Z+nV
	BwvSXXyQ/b6Jg/I9ftLbS8hThilzPML2jbyujeNOVxUaITMQ9RBRcqF6w1yKJYUaOSuh6
X-Received: by 2002:a17:90b:570c:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3b5e06a2a1fmr7851871a91.51.1796606062704;
        Sun, 06 Dec 2026 17:14:22 -0800 (PST)
X-Received: by 2002:a17:90b:570c:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3b5e06a2a1fmr7851837a91.51.1796606062162;
        Sun, 06 Dec 2026 17:14:22 -0800 (PST)
Received: from [10.64.68.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5e2569e3esm12775892a91.7.2026.12.06.17.14.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 17:14:21 -0800 (PST)
Message-ID: <23b75541-4f1b-4445-86d2-5ef47305f13d@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:14:14 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] arm64: dts: qcom: kaanapali: Mark the DCC TPDM as
 failed
To: Joonhoe Kim <26rote@gmail.com>, andersson@kernel.org,
        konradybcio@kernel.org
Cc: suzuki.poulose@arm.com, mike.leach@arm.com, james.clark@linaro.org,
        leo.yan@arm.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, jinlong.mao@oss.qualcomm.com,
        tao.zhang@oss.qualcomm.com, jingyi.wang@oss.qualcomm.com,
        abelvesa@kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261204202341.1456-1-26rote@gmail.com>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <20261204202341.1456-1-26rote@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: yo_dVFpb4itceM-BRcGGatLECH6WKiSZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfX57PUQyDOHO1N
 UcJyjypffSsAtmn3zHyIiPLPm0fqhhsYi6FlVIhzxzrZdjjM9w9+BwcynHt6mU+Ia/zqjAqWb3f
 ofvzfF5qTgs6OGIkMuOXRdx/VaQhe5g=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b16086f cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=LShDUBHrZ0l5q9Uuh2YA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfX6VAsJhB5GdYM
 72aH5+Zi7TaCK+ZodIxxbGF60DcP0DsF3DpEfFE6RoFJDA4e4fOibns6/oSC/4FqiSB+rPvnTkI
 5jTEjAa93eyX6FtZM3NykYi4GHSGFeSeGQqz6qrjrGkSgv6B/3IJPqRX2IiKFcVCZ0IH+cYevzU
 3u1UI1t6kq2m9oLRX/6nKZUSB6e47bOs2JkZXQIteQ0fksNKgtLkHrx9PHbpzlJ2b3Wyd/hrX0k
 rvElKi7+ni1u5MqbBJQpkxHt3euFy/zw0OwO3b0dVCqxWGIXUzJhOfdweOj4stSHQsV90vlqXT3
 M96O6uFwOvUD3xEo6rCOMgO/fq6upceNdoGXBYyfDTYLX06g+aBER8KDixnbK0gwsaTq6M7Au6O
 /G0JpNIf6SY+wdZ5c+ojgyi1OVcPAblTK7pOoq/CcAXkllZEyYEA9/36++PHMkSioVl/Nhrr+Jw
 boEKPBgyieTt6Bs61AA==
X-Proofpoint-ORIG-GUID: yo_dVFpb4itceM-BRcGGatLECH6WKiSZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_171425_324961_A42CE7AF 
X-CRM114-Status: GOOD (  22.01  )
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
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/5/2026 4:23 AM, Joonhoe Kim wrote:
> On the Lenovo Y700 Gen 5 (TB323FU) with recent firmware, reading the
> CoreSight ID registers of the DCC TPDM at 0x10003000 hangs the bus. The
> AMBA bus reads them to match a driver, so the boot stops there and the
> watchdog resets the board. Older firmware on the same device allows the
> read and returns 0x001f0e04.
> 

The TPDM DCC device has an issue powering up on secure devices, which 
prevents the AMBA bus from reading the PID registers.

Mark it as fail is a correct fix.

Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>

> Set status = "fail", as shikra.dtsi does for its DCC TPDM, so no AMBA
> device is created for it. Boards whose firmware allows the access can
> set it to "okay".
> 
> Fixes: f73959d86c15 ("arm64: dts: qcom: kaanapali: add coresight nodes")
> Suggested-by: OnickerMeow <277483795+OnickerMeow@users.noreply.github.com>
> Link: https://github.com/joonhoekim/tb323fu-linux/issues/9
> Signed-off-by: Joonhoe Kim <26rote@gmail.com>
> ---
> Changes in v2:
> - Mark the node as failed instead of setting arm,primecell-periphid to
>    0x000f0e00, the ID that commit c8ea5f41b421 keeps out of the TPDM
>    match (Sashiko)
> - Drop the dt-bindings patch, no longer needed
> - Link to v1: https://lore.kernel.org/all/20261203145953.1889-1-26rote@gmail.com/
> 
>   arch/arm64/boot/dts/qcom/kaanapali.dtsi | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> index 132577d540bfb..aa42f236a6926 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> +++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> @@ -4768,6 +4768,8 @@ tpdm@10003000 {
>   
>   			qcom,cmb-element-bits = <32>;
>   
> +			status = "fail";
> +
>   			out-ports {
>   				port {
>   					tpdm_dcc_out: endpoint {
> 
> base-commit: 799dd936553182df5770dde7f38d94c8337df75a


