Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37635606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 19:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t2ynhzJA;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nfIBr8YY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eJyFYvj/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=++FD4xT21pau2Nimsy2wsb79TsH9fIyBq3pozSIXuCs=; b=t2ynhzJAUFU2Az
	/4iraHI0Jbf5vFGw7trH/4eMkt1faxW8coQgjKI89uiAZHXGRZqs95jbZzc6Mls5RQdAWiJOs0j8r
	L/LdmpdL2V0KnByDJ5MNztiXf3hkUules0UcV1R7dFPQgqj8KqFCKULvbsKJSjQcM9wbEWHSDVIyf
	KigOnvUpLHyjti5JPduNeuoWCw1j73Ow8xshNB48XIFqpcTQCj8E4uMCAYdpSAxXPmg+ntPZXzd6k
	i6C7eOPTcZ1iAaymR+CaHWMInhQaiVO8V/gSngEQ+CKjTXDpoIdcCARQBRr9eSBHe3rh17fEPCo9r
	IV7BwzI6NT1o8zsC/nHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjhL-0000000GOB0-0HCz;
	Thu, 10 Dec 2026 19:20:59 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjhI-0000000GOAO-0MZr
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 19:20:57 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEvNrB1930574
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 19:20:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	++FD4xT21pau2Nimsy2wsb79TsH9fIyBq3pozSIXuCs=; b=nfIBr8YYqlhRwpRq
	rzdNt2YHtlJCvXBj8FOxB/G65tPubs1YghFC3DqI+IL3addwulnGdgwUFIt8woTY
	RnTIjoJ6E+/+Ri0GGY2NVxTRH9FXuUcvguq4Yo/x75TkLOPyNDcjlLqJlvSbu8SH
	+SpnmsCCKPdQsNL5IFkGThIec5e0O/75SlaZQgdo0Uma93xgZCUMpJRNn9WiH4m6
	dZV12JtDlcJZIZqI4xYSEcLeG1XXCeZ3kT5npndXrd8H/vqrT/f4CtIub8kXmJX/
	qmc6CT7DxzCppcy6zy0ng/58lLZcJonnzjz3Xtq8gqisLjnxreoekLtG953CZF0W
	BYj+Rw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfxa39fd4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 19:20:55 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-387504b29bfso165625eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796930455; x=1797535255; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=++FD4xT21pau2Nimsy2wsb79TsH9fIyBq3pozSIXuCs=;
        b=eJyFYvj/6zx4NiNGWGG0pCiTzcsqkw7/kGDTEn62mOiCsw6qvkq1KevQBYkPctoHYK
         InVFmRHo9BJZgX25s2hqJASmnBVeTJWY+qcwusFrf/J4ZR1NREa3T3y0+a7Antle5Yoj
         IUEMU2JXvZenKaSUdgkxgvyY1jenxqzGc9gZUeB0Dbw02AKwPX9m6VszoE+QzR4IqkS8
         F8D9Lv6UWQyTok7BWHsnK/Ksf0kpHcyeiDZ0aVkTnZVMCaVmTiekhsTiiMGUF1uvbchz
         JYID87C/4iqU05F5iqs68KQD9zMvgo70EUAACQ/XlyYFbgheMBUJtCw5dozPLH3vJi2G
         4vtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930455; x=1797535255;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++FD4xT21pau2Nimsy2wsb79TsH9fIyBq3pozSIXuCs=;
        b=hLRjZaRWybskPO/frO8vIAL/iRzkGzsdxqqenbAff/Ogh+mjUH778m5TcdharJJ9hI
         +J/vZVpGO8n2Q5K8upV4kVR+4zBo99+GjnPNWDHShOyZbvD870dc+Gx8Ck014ovKWQoK
         Aax7JrOGRRjuxglzC8b1vvbhan9dS1C4wWeon7QEZiqTRsEtj4HGU/5cWRLhM9C8oOVG
         bFXEWLudbCBhnGCpMgfDSAiQ7RBDjo/5V+0/LVamL/SaydfkiAt4T8Rrd6ElQTXeVJ9K
         +Hiq3nVtpJcsSzK04nEU6r4Q2mXhahP5idSSUXnDsqa6VyIWwPvq1uUZljlFSqkrkw8m
         kb1A==
X-Forwarded-Encrypted: i=1; AL+hErFSdGWpZ5CA7LIJnBoWAJNObGj/apG7xcysPNQ09gmQJXENwT+h3i4EZwk1DrgzkcuYQIs6cvdHSR9Iq3miJlLg@lists.infradead.org
X-Gm-Message-State: AB4q+uENE6b08WXy1kNMBrHM8vQ88DhC18DzZ2c5H+gG6wC5fRamNcQS
	l1/eAVGOdDybvpm+dGWqwxSg76Mw3pukfER3mJwvuYIOdLda3tdt7V+X/DQ5JcNfERTP8wT3rN0
	2hW7hmppN/4T5Ovu9dPEUnr7iGII0zY0td0PrmilJRNDns76RvF43XAQhM8lY5jjte5lB+z5zU+
	RJaA==
X-Gm-Gg: AZFdTZdk6civNywK77/2l3oH0A0oEApkGBl1rIBF5UvhXJPY66nDNNWhXcBSZqO78bF
	8otwcrhAz/Uz41KNQadUDuOzy6khzcetPKf5m5Al4WUayHN8LBQj4pmnKryu+sCQErNsWhqlFz1
	IYVD9OwU3keOa7N6PaZjKOS/2PuEABclLaWVR8P6k00o4015k7KJQNGH2uQnFaCCFX1zabMlsO6
	5ztJkWbVdUS4VcR9+lGo/4jn6EC0tiRXa5ZlPhPXYqFqiXcd7kF5G8ArV/P9AvB+wYgfGk7YPZA
	tsPaMKgsIv3tLSJC19/41YDOW9Mb21byFyam6fMsIFytaMDLALFKsiLTFhiVMKy+vlCfnV1X0d3
	EXhOYbn/DKXeDp+d+38mbR/9Gg8RBluIk1p324XWYf6xjLE8TiGmYyma3BT8j8V4IaVFYtbF1AQ
	==
X-Received: by 2002:a05:7301:580b:b0:387:4c2a:ecf4 with SMTP id 5a478bee46e88-389e368c136mr72624eec.41.1796930454910;
        Thu, 10 Dec 2026 11:20:54 -0800 (PST)
X-Received: by 2002:a05:7301:580b:b0:387:4c2a:ecf4 with SMTP id 5a478bee46e88-389e368c136mr72567eec.41.1796930454267;
        Thu, 10 Dec 2026 11:20:54 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61574bff0sm523314c88.9.2026.12.10.11.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:20:54 -0800 (PST)
Date: Thu, 10 Dec 2026 11:20:50 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, reinette.chatre@intel.com,
        fenghuay@nvidia.com, arm-scmi@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, trilok.soni@oss.qualcomm.com,
        aiqun.yu@oss.qualcomm.com, yin.li@oss.qualcomm.com
Subject: Re: [RFC PATCH 1/4] dt-bindings: firmware: arm,scmi: Add MPAM
 protocol
Message-ID: <20261210112050.0000515d@oss.qualcomm.com>
In-Reply-To: <20261210113420.128-2-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
	<20261210113420.128-2-huang.yiwei@oss.qualcomm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX/mWBwJGqo4rK
 NhX9K+yVJM9b5gZUBe8MxBr6CmWi2UxxMLv2DZvOIavSebH3HLBwo77Mju/N5VsNIO6Rppf0HxU
 7cHQJqBGGnTmBHaCgs4yYsSgFUFJoDK5lbwrNV+OBQ2Zk2nsrOZY9rAh1mf8mOwMT6VW3xJtKBq
 N0+T4TUZ5yZy08IQgOBwVrhlWOUJFtVKOxmbvfv8yxMb/3+w2vs7/Y1Y1udg0iD+qzgZG0QwN3I
 vt0IP6UOSFI/sq9FoucMoMGXWO4B4uYtjb2xP66Gd+kf77iMnXw2DzxBY0IXBRTEvecbBzUzctK
 RvIuD4f0o/0fhX3VZh8DAPKMWqcoXX4K3LhtmtM4sBDC5LFTtKYp6clN1AtfknvryDLmL2igHb+
 os0t/Ksx8TQf9zeTXTp8Ix61gwHmiXVdpFzF7Z8wZ3M/EuwzqW6lGdYZTDAC18Hc91afM1ODh9N
 gZSNrxedK+J7ehPYtdw==
X-Proofpoint-ORIG-GUID: y0sSXKJvRbSpaYzbHYEQ_ZaM9Ys139Um
X-Proofpoint-GUID: y0sSXKJvRbSpaYzbHYEQ_ZaM9Ys139Um
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX5fiFjE9wdlKg
 YA+7L3UJJwdPYxbWQ2+AKKGOnzI3xF/MDZSfIOimrAQ5GBwu4vxATsefu3HoTbdm8G/uOrbUa6R
 044AFMy18aBI4TVQZfa3Ri9GkQdqzxw=
X-Authority-Analysis: v=2.4 cv=XZUcX455 c=1 sm=1 tr=0 ts=6b1afb97 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=HheOeTSIJhPMalFq_oIA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100077
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_112056_137525_3AAF1DC9 
X-CRM114-Status: GOOD (  18.95  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 19:34:16 +0800
Huang Yiwei <huang.yiwei@oss.qualcomm.com> wrote:

> The Arm MPAM Firmware-backed (Fb) profile (DEN0144) defines SCMI protocol
> 0x1a, which lets the OS access the registers of MPAM Memory System
> Components (MSC) through firmware, for MSCs that are not directly
> accessible from the OS.
> 
> Describe the protocol@1a node, so that MSCs can reference the SCMI
> instance that implements the protocol.
> 
> Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/firmware/arm,scmi.yaml       | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/firmware/arm,scmi.yaml b/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
> index 6fc44105f1c3..098ae3f74d3d 100644
> --- a/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
> +++ b/Documentation/devicetree/bindings/firmware/arm,scmi.yaml
> @@ -324,6 +324,18 @@ properties:
>      required:
>        - reg
>  
> +  protocol@1a:
> +    $ref: '#/$defs/protocol-node'
> +    unevaluatedProperties: false
> +    description:
> +      MPAM Firmware-backed (MPAM-Fb) protocol, used to access the registers
> +      of MPAM MSCs that are not memory mapped. The MSCs reference this node
> +      with their 'arm,mpam-fb' property.

I've no objection to docs being here, but oddly there aren't equivalents
for the other protocols. I guess because they are documented elsewhere?

> +
> +    properties:
> +      reg:
> +        const: 0x1a
> +
>  unevaluatedProperties: false
>  
>  $defs:


