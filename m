Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23BEE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 19:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=To9aUJ1C;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UsIZ0SbV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QbmogB4h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cXgg3rf9HxNaD6dniZQ8V21gXJGh4CUAUi9ECTIM0Mo=; b=To9aUJ1Cfychsq
	EWF19bP+xuRm0cuOWkZjWbixNywwVpeCw+m6JLnU/peyYgC3GGD9kuWi4zjvzpGnoqS5M1p/Rc/KN
	a4+WHBL+bSY+MG3yVA2hAS8YnDUfO/0r/cvSYZTKn16YnHUsVStqyNL5dxXdJN4nLne6Fb1JLP9oM
	Sr+PGqEqXF2HmzYWTUEwAcygkluuHXqHNWsAWq2ieDeEdM6bBLgYvMt2q0jymsteJ/2f+jrp+4C5/
	6oCDffYf3xEXnzix6TyCbhs7eMeQRqPVe1pUUgvRPWbF962K6t8WfsUkT1F8EbcQsOEzEDExroc6Y
	LtdKAScRjFi59Qg9e1og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjvG-0000000GPls-2Uup;
	Thu, 10 Dec 2026 19:35:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjvC-0000000GPlB-2cwF
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 19:35:21 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGD21Y2397323
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 19:35:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cXgg3rf9HxNaD6dniZQ8V21gXJGh4CUAUi9ECTIM0Mo=; b=UsIZ0SbVGGobSHEW
	xfuSdGDBqcWGwxHnt7dqKymkUNvLRa7UdgF/Llid1z6BPIEIkhJvPgCo3fZfXV+l
	Vo/yTt6yUSb4g5mPO/W1bJQcBe67nS4L3NLvRxT37z0c8OM7d/CB51KeKu6+2Zud
	pJl1BvGoNUDLjaJ8BLLMuoA8JKKhxtj2U+YCcpof5yXTgpTTnVABcEuWMwcP7Q+S
	7NyFPJfnuNJQ4QW0vMTwhDn8BOyAQNcbXXS4jl1w3u4K9hzeUBq5vFrTPK0jHQpb
	QJIGwdAATEPzocoeYoaKmEFhhmNrbdGziWrJkJTX6uvGu++V4sIoyv2+dcis9YjF
	lr3qcg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2nbr91-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 19:35:17 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b890462b83so127900a91.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796931317; x=1797536117; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cXgg3rf9HxNaD6dniZQ8V21gXJGh4CUAUi9ECTIM0Mo=;
        b=QbmogB4hhtUk1RgzI5Vr2tSF9poC/EHnH5/ACbiJTVqLOMYYZXpf1ERbCWIw2EVw23
         a2d7ye5PeEJajwBeWUkrLOE/VC3Zds1NKfd621RyzhVMJZt1pA0nQbZSNkchXtTrmJ5y
         iSHefmFVc+pHeujO3MJRk9CpAd/zPOsOtlJNAoFqRQI7RHfZ7WgDGpN0cL5KsactxjVZ
         fX11I6tno8ElYT2Tno90rRt542J9wlpiba6ey5G878jsPOBk7rBKrWp3V8555Lcw/MPi
         CcmXSm+s7+d5/4fo8SqH+fHa5DGtullIVPvpFake6jjBtcdo4sda1vFHevmrh0Cma0lw
         JRow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931317; x=1797536117;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXgg3rf9HxNaD6dniZQ8V21gXJGh4CUAUi9ECTIM0Mo=;
        b=GPp75mSuCt8WXwk0tk0FSwJZqtMhw7iV+ThM6dO39bP+i6/Xa6u92Pifv/1ao7/Jy9
         W9m9mhbatxENoCOXsduG0m6CUrQ3+l4SBXdRzjiHz8xBAj5uYmdFX5oamdqRlkUqKnUz
         lyqBqhsV2C5tHybSJlf1RO2F5ePAEnSTmm9SMNbhXmsbY7tVJa/iml0LEjgXCQCee8xV
         ZYK8uOsm5VBpGQrO9OFhokFK3By8stV4LaQwozxRZn1ulsK3qE5tYWxtgRsim5VDqHx8
         AcI4KJLMXAgw5U9hcdss8Ed5JZndtgjdM2bi3szsPDYh3SbWdugRxt1SUIoPMShu+PyO
         KRVg==
X-Forwarded-Encrypted: i=1; AL+hErFda10m4EOacH2XfsEpNYT5hhyqfQDienaG938+LTV0XBvGZVK2dcByR6pZrfRxsZgiroxBFx0rdSiOEFczhXGD@lists.infradead.org
X-Gm-Message-State: AB4q+uEpJLK7KZE0bqSLv1LJ4Ei0YEEzW2lC1F/dqc1czhqtA1dx9HLe
	X8D+kjUl0+K0ssWzF0+S5mZ/LgvbTUwSEI4rRGayY70bO5oj0hFVr5VZVW4jnIoRt99NVMDjI29
	xRlQfFBGeAuuKzWSZfdTSnE4uHL4sb8Qw/MW7c6BLSmlrxVUvykPF30WerVPDocVXaWeyiii61t
	9log==
X-Gm-Gg: AZFdTZcyzyEXAg7O6QEjjcm/+1qo1poLfK8iV2YyWHvwkGFIiRY+mKgh5kABtjOO+Rt
	CuLvqSFcQyYijuxa9aKKYoADtcuiggkfEen6OQf0SOYYrp2WCpZt0P4/rRJ6ujtLp00yuaTBoKq
	1INmpjq1pugrRPJhVDoMYOESvlU8RKTZn75L7UZY//oneunD0jVRBt0ML+YwmohBRgvR8Swl8eI
	i5758OESUFOt9I2WuzS4eqwmxcMnxNgaGgy/0EClxmI3lQi83EM/+35qmeqc206M0b5dL6/MJuv
	qdIKmezq3B4gLuAGFzXw/cE0nh4glkxEuSR7tY9Moky1ZyysYYAEIhMh7jU3YQihRg8CRvmw9qC
	qtFPhikwTUYn+zmygb0acBmKdZTTzGya7oXXPErUQnu5BPS3t/9N1pjnMzO1bdAnahS5OaJsi9A
	==
X-Received: by 2002:a17:90b:2f8c:b0:3b8:a704:782d with SMTP id 98e67ed59e1d1-3b8ba801ca2mr74592a91.34.1796931316973;
        Thu, 10 Dec 2026 11:35:16 -0800 (PST)
X-Received: by 2002:a17:90b:2f8c:b0:3b8:a704:782d with SMTP id 98e67ed59e1d1-3b8ba801ca2mr74562a91.34.1796931316463;
        Thu, 10 Dec 2026 11:35:16 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bbf3ad9dsm51785a91.1.2026.12.10.11.35.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:35:16 -0800 (PST)
Date: Thu, 10 Dec 2026 11:35:12 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, reinette.chatre@intel.com,
        fenghuay@nvidia.com, arm-scmi@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, trilok.soni@oss.qualcomm.com,
        aiqun.yu@oss.qualcomm.com, yin.li@oss.qualcomm.com
Subject: Re: [RFC PATCH 4/4] arm_mpam: Add MPAM-Fb over SCMI transport
Message-ID: <20261210113512.000038bd@oss.qualcomm.com>
In-Reply-To: <20261210113420.128-5-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
	<20261210113420.128-5-huang.yiwei@oss.qualcomm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX11MfnApEyzKs
 nMgPa+m5jlIo1W4QVahx1tIIyhcIEP13d98MPh86imzOH7XsNblFF1qJKjNJ58Jn7/o6xLeIEEm
 NZXb5Y41XfKXDVxMlPaDHTdRTOjZrQR2je0q0qsXygXmcXzuo49ExlmKBv9zwEH1+vNMfz3qgB5
 3+OIusSxDKN5letVT7Mq9dxz+FTxy6HXWhM1/KVxlB4b6rdTCBqbzfZxIRHXoVxKBktd2hfb3H3
 DAaCBAeKq/0yfgvpLeKaA5YDUYdnuv3lu3MIpPf4POwTve3F8WRKE4fiSYFxLzjh1ZR3xkkcehP
 swnQ7bb7tzJnpQurFHXLUlScpEyCO7dOqEjc1QiZxLdci4xHiNPn+MmnWvRsTY4qQ8rdUth9jU5
 XNFZkYrA8N27MabucYNZuUUWBPbcGKFXd1k2QTlo+/z8VNUktKjetYrMJ1JVicYIJSl+gAmWa5d
 6Kwn/cbF562ytvR2QFA==
X-Proofpoint-ORIG-GUID: DErcUqXvqherMPMSl6PnH0O1VGp_27eC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX+xTJ/BftrRgA
 N1Hkh5guFJmZAJ/MWOx8DQ+hrnLyYROB5qd+rLM+tfV5Qo9Zz9raktnA+Q/y9DyRXBmO/BBP3ze
 I3OAHqCEcRpLdGiNihCJRBy3Gk1EfMU=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1afef5 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=70Y_GNq2Di-EjvuNyF0A:9 a=CjuIK1q_8ugA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: DErcUqXvqherMPMSl6PnH0O1VGp_27eC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100077
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_113518_674555_2E3C358E 
X-CRM114-Status: GOOD (  22.84  )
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

On Thu, 10 Dec 2026 19:34:19 +0800
Huang Yiwei <huang.yiwei@oss.qualcomm.com> wrote:

> Add support for MPAM-Fb MSCs whose registers are accessed through an
> SCMI MPAM protocol instance.
> 
> Register an SCMI driver for the MPAM protocol and associate an MSC's
> 'arm,mpam-fb' property with the matching SCMI instance. Defer MSC probing
> until that instance is available, and create a device link to order MSC
> removal before the SCMI device is removed.
> 
> Route register accesses for SCMI-backed MSCs through the SCMI protocol,
> while retaining the existing PCC path for ACPI-described MSCs. Errors
> are handled the same way as for PCC, by disabling MPAM.
> 
> As the MPAM driver is always built-in, MPAM-Fb over SCMI is only
> available when the SCMI core is built-in too.
> 
> Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Just a few trivial things inline.

> diff --git a/drivers/resctrl/mpam_fb.c b/drivers/resctrl/mpam_fb.c
> index 54834052cbde..b7aa64826077 100644
> --- a/drivers/resctrl/mpam_fb.c
> +++ b/drivers/resctrl/mpam_fb.c


> +
> +static int mpam_fb_send_request(struct mpam_msc *msc, u16 reg, u32 *result,
> +				int mpam_fb_command)
> +{
> +	if (msc->iface == MPAM_IFACE_SCMI)

I'd do this as a switch. Maybe we will get more transports in future
and in general there is nothing special about SCMI vs PCC to have
one out of line and one inline.

> +		return mpam_fb_scmi_send_request(msc, reg, result,
> +						 mpam_fb_command);
> +
> +	return mpam_fb_pcc_send_request(msc, msc->fb_id, reg, result,
> +					mpam_fb_command);
> +}
> +
>  int mpam_fb_send_read_request(struct mpam_msc *msc, u16 reg, u32 *result)
>  {
> -	return mpam_fb_send_request(msc, msc->fb_id, reg, result,
> -				    MPAM_MSC_READ_CMD);
> +	return mpam_fb_send_request(msc, reg, result, MPAM_MSC_READ_CMD);
>  }
>  
>  int mpam_fb_send_write_request(struct mpam_msc *msc, u16 reg, u32 value)
>  {
> -	return mpam_fb_send_request(msc, msc->fb_id, reg, &value,
> -				    MPAM_MSC_WRITE_CMD);
> +	return mpam_fb_send_request(msc, reg, &value, MPAM_MSC_WRITE_CMD);
>  }
>  
>  /* We only support MPAM-Fb protocol version 1.x */
> @@ -227,8 +356,8 @@ int mpam_fb_check_protocol_version(struct mpam_msc *msc)
>  	u32 version;
>  	int ret;
>  
> -	ret = mpam_fb_send_request(msc, 0, 0, &version,
> -				   MPAM_PROTOCOL_VERSION_CMD);
> +	ret = mpam_fb_pcc_send_request(msc, 0, 0, &version,
> +				       MPAM_PROTOCOL_VERSION_CMD);

Please break out renames and potentially intrdocution of wrappers as
a precursor patch so we have less noise in here.

>  	if (ret)
>  		return ret;
>  


