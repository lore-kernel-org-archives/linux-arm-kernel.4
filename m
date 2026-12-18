Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A9D606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R9ZBnkm+;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jwDKh+jA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jk8nKSeN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T3GpRC5rtyZX/04aqIsgXF+abZpc1Jcw7pdxfR+D3/g=; b=R9ZBnkm+DOGtOD
	PNw9yTUT/SMTLvUkfPtC60rypDwl8+woNy0R5+uR51Tz0Yyjq+9opXUYtmGjyTASe6S81iUpqr2gO
	yfxtjp3fK/jLZPjDoYybx98mds+s3ZdonlTszgjF9l0Rk4Eoj7exjLQdAzcMOxq9eiyzgV1tIuexc
	w+aHzrJfqVtEv79ekbIGkOsCMSB/MIeOrbij7kaWxboJhqetxZU6BKd+OkOzlIqpzYVzK9I0X2qDM
	jvg7PZbH8dvBW+c5N5gQARNM6jml+3rBZAVgrqZNw9w4lV2Fmstg6t3dNFrE9eqjKAD/QSDAM9Y6/
	t+RrxcqoOJtc0naJnXTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUPD-00000001rSt-3Ysa;
	Fri, 18 Dec 2026 09:37:39 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUOe-00000001r7A-2xYy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:37:18 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QNPr2637393
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:37:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T3GpRC5rtyZX/04aqIsgXF+abZpc1Jcw7pdxfR+D3/g=; b=jwDKh+jA+UCbAEkV
	pyU7LcQq5btm6cerK3XLfRaHPm6oYCGd3AjauE15x9NsGjapcBvw9EyaI6OhFfTO
	WXlOUdCnoU13sa593qsR7ubzbBer+niqAZFMNRMkp9gmlMurGJHO2Kh6emb72bmn
	L1/Vr/5rtSdJwoX8uNzYsyMoDFOf5+Y+CWT7YeDzVx1oq1CDYP8HjkjXZjmFksgB
	3AZjH8KYND8iBbHJkAmZ4PbLWmAK1uwD9QSM+ZM48O8PB/elDwLxCNuSzeUAKKs1
	tFvFloz2i4zxEq3QHSZWC7XTL3TJD7GO2O73o87v12RCQrql/3+BcvtQ3WxU+Eaa
	tHA9vQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp882x26-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:37:03 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56033a7dc23so3336591cf.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797586623; x=1798191423; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T3GpRC5rtyZX/04aqIsgXF+abZpc1Jcw7pdxfR+D3/g=;
        b=Jk8nKSeNsAH7iO4dx3dtoGfJt3fmRAmUordDHKn1yGDLb5BrVaouk+jqENuQSL/pS5
         tgf5Zbp5EX9Z1Y4L4JAZrIBfnfe24YabLXTL1T2Oj33xSduVjcTr0MmgU8sp4snDsGQf
         6RUc0suYqJSCk969KwBIF7AK0p5lKKUKS+X1oILaFPQmTjiLCWau/MaGvPo1j4K6FIp8
         8pYUmLy6g8fkWRkyWrtEeRUKIuyhn4NhLPQDE076Kj0ADvTD+HfZNIvE2W/0Pw4X57js
         knnMbh0NVwIB5ju4mw17dJX6UT/lQi5vemF1A+ZBozjvbcoaZPZpOvuWmTUrXFXCFZ40
         ExBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586623; x=1798191423;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T3GpRC5rtyZX/04aqIsgXF+abZpc1Jcw7pdxfR+D3/g=;
        b=UD9dZMt/x9v/p8zuS9rysG9EPahAOYqHDbXghCchmucuv7RBIu+8/byrqbXm8JNvCc
         tuMMcVIcQH10ufoF/mgI38s/zTgPD5SPqPBsDx1Ml2yuknQ43+QQDhBN1Ajj4VU/5EeH
         +iOztfF5kk2djGTJGeTFNhtjzoMsHKzSkaH75fPL5u1NyXMtMgwWhYcTwVx0Elm70Vlx
         5F2V/M9FOmKnhcYCMyeTfmXuvfMXiIjZS0x8n66X6bqckqJtQHw3oMNzeqpLxeNqKbTT
         uupWjVL41ZcrPSYLZttl4o5u10Oj7RBgBi0CDWvODwofSqkF/GukOKJz3cExd3nMdHqJ
         j7rw==
X-Forwarded-Encrypted: i=1; AL+hErEDUIKsAu1tSp1ONlrcJBoggMMPS1Tts5IbyVTjSb/eMu3nSV3I27mt/xmJ6Geg9QP57qs5+xkw9JwDOJTttjle@lists.infradead.org
X-Gm-Message-State: AB4q+uH4pmU2akrdxPVa4xzXWBy0WvorleiaeoU8rCYm6lJ51pK76mIm
	WJ5XVLHGYwr1vn2x3aCI7jyNBxVsljBKSmpgE8ciLfAAilkaluPUep46idka+21yXBI+xziwno4
	1MKKRUj1Yu+mIPZAKtZDheqrDcXw6cTpU7TlLSBCKn7xZO11F3iScSyvSwVkHmqWfmmoQJAw1Zj
	iIYQ==
X-Gm-Gg: AZFdTZcp8F2kzfcXn2a6AT+HWeTFKoa/3RP17p1nKw17/o8EAJNcuILTybgTbG7sO3V
	1DV23ds/CRQSxjRspLiLh4HomJJ9ZiyhCKC8XGl9KalXZi5/L98kY63zOWOpDgde0B2/vLv3k6v
	kxspkJqnNjClnabP+I9LZPrOwPSBVR7n8K2h4uanV50ClOizSst6SeMk/OAuhkgNKa5bjRtM2vu
	+kh0chZJxovv5N1UfKl2K43d5Fsv5iPFunl0w4B0bg4JS7P6bS52rTeqww2y9YkhK3QTcuda9dd
	cSXWMSPm0PYRnFLzGPFhKmnAnjgXeYVJYHKd4fnz7zEQ7I7q8dPXpw0M6o9ci+6mqH6b5N5frWP
	3P4P0wC7+qpIU69WnzUVURqypB6ZLuRFjvHwa/f5vxMWSNsfdPhEvAD0yM7k/3peA3SnusLsj8j
	DL69g0tQ==
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr103517861cf.0.1797586622949;
        Fri, 18 Dec 2026 01:37:02 -0800 (PST)
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr103517411cf.0.1797586622320;
        Fri, 18 Dec 2026 01:37:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c971a5955fsm2724180a12.27.2026.12.18.01.36.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:37:00 -0800 (PST)
Message-ID: <92a79124-8478-46dd-b023-1fc8e0daf7f1@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:36:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 04/11] thunderbolt: Walk router subtree for
 rpm_complete
To: Chunfeng Yun <chunfeng.yun@mediatek.com>,
        Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Sven Peter <sven@kernel.org>,
        Yehezkel Bernat <YehezkelShB@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
 <20261218061406.2269472-5-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218061406.2269472-5-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: h6gttLG8dt9SKkFo0UfvuP4qFHg6tsky
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24febf cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=jL7wghh38WZc512bbKEA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfX/KbWv5R7PCBZ
 fCp07C5UIblxset7vDUHUcjzlxGrsC+E7o+R8DVKEE092dfECA7bCDoEBpIZcKAUYgKEa5vW84u
 MP/hBFCFxA3/ABF4xGYSUMLC76BNAmls8D/3Vk8wq4jJ9ujnsWmp/eToI5JgSJgcFfueFOnrsCd
 PCRgx6YZitLH+VoZu22pcWkzztavs4LhnKvb99fuPCTRJFd/aZQs/GyKRmYP1qDCbosuz5fgxGa
 mYnUYBoiT8uCn+EkEdudXEOfjqkor0ILPhYdh0ZMx98R0cAitb1C0RJruM/Sylk149iBxL33l0U
 3m1z5Ixm+f8I9sTr3Kuyv61de5wpy9F8+IGH2JLntL9zDxCksrj5eTe23Lo1BBfocEYjzI4owLk
 pHHxSToUiHrJ9XKpo9iX5nE2A9R4TD7dIDj8/1/sUH+RhKNsKy1/oycqblXW/5Y1f/1BmBCvAnC
 TBDaJQPTWJPfiEtdwFQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfXzcw/jffu5iwj
 ikusz/JV4qZY7ft5GpfQO+ng7SO71L/+L2q2x4GAWViQhiPC5kGJUEatktw4cIXDL2ZOfQJe7Wu
 mexYFU4i/UzgvLa61Qa7xS6QNSXnMF0=
X-Proofpoint-GUID: h6gttLG8dt9SKkFo0UfvuP4qFHg6tsky
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_013705_744083_F1D92447 
X-CRM114-Status: UNSURE (   8.81  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 7:13 AM, Chunfeng Yun wrote:
> Currently, remove_unplugged_switch() in icm.c traverses all devices on
> the bus using bus_for_each_dev(&tb_bus_type, ...) to signal rpm_complete
> before calling tb_switch_remove().

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

