Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9618606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S1Z8Cdbt;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ENtwppQ+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=abZ74Kmz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jzbBLJTF2/FrHqpnMdLYz5gg7G5cSs9VBWRugFskQ3I=; b=S1Z8CdbtRAzgRz
	04fad8LbQMLD+u+V82ychNoetkpiqy6+lw9E3AT2M9h5av2oQrw8iTSmHJyH/INXctjyuS1aFIxh6
	tam4A5+1oNqSUrHQl1+OELO/sINrt6uhrMa6zsGL3HYiM6GstjHsThmbTn9cTpWLdBZdnpJWQD+B/
	LydX9xyZrEFqTMgyHbll23yOqyJtKLfQpkfP04HIrAWJKq6CIvYw1ju+68r2/0RGa7gTQZ7alSovq
	/j97SqMQvNKSxryenUI0I7ZiKWcETkA9rShlirGjdMjRHq8+MQTM1Mz4XRWdx7LhkUz5A5eD+2HgK
	s0oUGWyPCjw/TesFeIkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxEt-00000003ske-2BGN;
	Mon, 30 Nov 2026 08:59:59 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxEr-00000003sk3-1qu8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:59:58 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GvrQ787724
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 08:59:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jzbBLJTF2/FrHqpnMdLYz5gg7G5cSs9VBWRugFskQ3I=; b=ENtwppQ+w8KbSaVk
	qpbo3umMrI+w/BKmBPCrwRlSgJemg3Y2wye4+P7YdvjwFl0W2VNOJSSMuZro+BrA
	Qx79E0Sfpq8VI/Qkf5M2GuXJWOT8mBaBy/hYES9ESjDkCgW92W7m1N0BKmX7Sib0
	1bx0NTF3erLQjkVsB8CB0hLHx0JGICbj8k/6FHbE5SRdH2M2sJBMb99NjPCi0/Mp
	5oFOJV1B5cWAVrHaVedhD6zZyO3IrHKktzsVNoZBQ5m1FF5esZ5Slwz6fFC/BUwK
	lkxd/qmnb0zuQ84wrZmponNLZyA0gwBoa7gEXCfW5BOMCkcH0dJom0Iq7bqyMqgG
	+mFhRA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89dckt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 08:59:56 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3846d5f54c1so11180575eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029195; x=1796633995; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jzbBLJTF2/FrHqpnMdLYz5gg7G5cSs9VBWRugFskQ3I=;
        b=abZ74Kmz3LLogu84s0lBD1iZukWxAQA4U/Xj7VDfRaZLCXaLs9NT67rPvMhdtSRwhM
         v6U8QwMiUuORT3l3fIhIj7tjly5Rj2czQ6l3p/YoT1WQLt9dZw1HR/igf/1dfQpCWElR
         dX4J5/QWR56QU6i0mhAHvXX86Fnx6s8xeMjVYChywQ0AmqRW0X1qFuC2XXxT1pQFuM7S
         TeS6p1iFg/0eGenI7+YilJQk9qhkRM/iTV9s4bP54ulyue5CilmezVUSu5uwqw2RqRNM
         GGb0D98UaJA1G9fcQvyQelpTOsYsFXtFlQuYgebvmHkYHoQYyz5DyJNdNgVvsseCRTTE
         /hPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029195; x=1796633995;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jzbBLJTF2/FrHqpnMdLYz5gg7G5cSs9VBWRugFskQ3I=;
        b=dMmqlhTURnzEHBBBMdlpYP2Ax/jHhjNv/XRwQCV4Ps7pjIgJipyoCZDKCz8dNrYxME
         cYD4gT0iuNsAHLgtbz4U+XCczS6cr6yoniqcKgBYPJaMap1DHTUHMtuSdNl1yG3ZlY5v
         tZ8HBjw8e5uJBpKpJgor/+uE5vprKNReVjqqs4CcHem7PlXDEeGJi/MEJ6smNUMO+8hm
         Ta0JhZcvcoMh/LH/OJSVQJENiKYU6aSmaRTsqFolop3DNoYEpLt5NYx0RgWf2hBYtTqq
         1gnrhzY1SoN/0Y+1fyX/42flcSuBdm3EUgNpFIUvrB40MsjZxEArYA0FZPgKPdseOZFG
         JtEw==
X-Forwarded-Encrypted: i=1; AL+hErEGhemzKSRWsp2mRSCd0nEmkzKTlZbRJTTo//ZGtLqiNo3e6EhcbHEecXGndOsvonvuFshqV+2dWW7N/jf7LXyY@lists.infradead.org
X-Gm-Message-State: APuU4Z9QZ6rg9mQLGM2b+UnK+XoupoHBiuv6V9EIsmY9oT0zwiSKaOvf
	/yUgEIDsSrvX4YJd5x8knQW2XjzvobmJNRUWlduIxbuDGytZc38UUINtuBWvQi0RerJrCDppj6z
	/iQqVonDPc292eerNlvCcYUs8muoZZYSLXmVY90nfszKm4zbh4DSILNht9D2sojfvzmVSNb8Dgz
	lhoQ==
X-Gm-Gg: AZFdTZe5Rsf8WM9YldaWr3nNaj3OlMgm2J4kyNN3YUXRFjVxHDTnGDYeojwYguMvzcD
	x+CTO+IqtsOVHIIxWABn4fxgiN0JNC2tySLMkxokUm/BkfUH31B8wdtvvoC15JlglP8C9ZBQLgk
	ZiNKqLe+qDTsj65LxO/29XOcMNekqoq0vRPjN56+MJcfZ/+OVtd6awYdxKtryvIyEDYu6gg7hLx
	dOJc2IQ6MDpo1/DzZpQ+vj6ZoaMnSjJXkd81a5Fuo2gVikcouNd1iXA8Y+Fdf3BSE1mfMO3/rkw
	rsM5bPAt1FXKLPKiiobZcLngB3BQpLUaWOabTfQWvK4XjPayT+vaCwhIKejrHgf88zJttu7HZ8Z
	4SjMui70DU5lko0J2a3rgStviBPjbrunrd08fS72fmRQFFSjHZPXT5uXJ9lZm6GSTfIVxGvd54o
	56Otw=
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr31611134c88.40.1796029195351;
        Mon, 30 Nov 2026 00:59:55 -0800 (PST)
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr31611108c88.40.1796029194890;
        Mon, 30 Nov 2026 00:59:54 -0800 (PST)
Received: from [10.217.198.242] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm71084366c88.4.2026.11.30.00.59.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:59:54 -0800 (PST)
Message-ID: <25559f87-6523-418d-8eae-a268f9f59dfe@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:29:46 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] arm64: dts: qcom: shikra: Add CPU idle states
To: Sneh Mankad <sneh.mankad@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>, Marc Zyngier <maz@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>,
        Anna-Maria Behnsen <anna-maria@linutronix.de>,
        Frederic Weisbecker <frederic@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261118-b4-shikra_lpm_addition-v4-0-46ee87e22576@oss.qualcomm.com>
 <20261118-b4-shikra_lpm_addition-v4-2-46ee87e22576@oss.qualcomm.com>
Content-Language: en-US
From: Maulik Shah <maulik.shah@oss.qualcomm.com>
In-Reply-To: <20261118-b4-shikra_lpm_addition-v4-2-46ee87e22576@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: k66bcYXYHK_UloYEsz1NQ_qkm4VG1giJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX6y77TjM0tGZB
 QxGIcUNJlODJ+sYAopLF9cbohwomqE41/RSgsGSzoIkL2X+dbpGUAqvsC06ZBb6Tbe5ESd5nYUp
 SJipAmQjJR3SLTpC7l/amIfya82xtW8=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d3b0c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Xy0OMOTbuvyND8trdNEA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX75ZK3BY6AQqY
 +lQz7MlLWQfRf3Uyq2DUqS69nBXM4Vl7Hgl8Z3BO9mzQmEaxi8atUWtsyrf6U4o1wI1QjDwSeLF
 cmTUfIJ3MZjzyqrCsyaIh1dIHjtEVLNdURcVAqp2lEddchOuHfGJNh3cax6u4pI+udKXcPRitsu
 IuM994p4GVVNRV6kAVDQUIquz6+WugDEEecgbNXepY6mwn8QHh4cbUPRrjcbcboVg8tAlXaosX2
 bg83dJALPDkJehPZktrev51F3s2CbURmNQ0qS5lMQcGpMQsJm7wKu6pdOJ481RGArGIhaiyo8NE
 bvRsdWks8xK1BiMa58mXZCc1yJRLc2X4mBG8s+SxxeCk+vETZ4NfDZ4HCPtbk0wizD6A779LDJK
 Egb/9RjKFD+BSdnnTxNR+6VAyvM/I+jaELsVuqkODOm448PAHioZS5GwVbEzC5QaWyt0YdR6MHE
 qLdEvxyRNAELQdKuqiA==
X-Proofpoint-GUID: k66bcYXYHK_UloYEsz1NQ_qkm4VG1giJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1011 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_005957_491417_8D8A0DEB 
X-CRM114-Status: GOOD (  12.21  )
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



On 18-11-2026 11:36, Sneh Mankad wrote:
> Add idle states for the CPUs as well as the whole cluster. This enables
> deeper-than-WFI cpuidle.
>
> Remove #power-domain-cells from MPM device so that the driver follows the
> cpu_pm notifications path to handle RPM notification. This avoids other
> probe dependencies that arise due to MPM being a power domain provider.

Reviewed-by: Maulik Shah <maulik.shah@oss.qualcomm.com>

Thanks,
Maulik

