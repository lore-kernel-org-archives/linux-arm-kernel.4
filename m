Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C9B606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yjHRTY4Z;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RveZ5ujZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WU6rKlFB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=; b=yjHRTY4ZGJ03G8
	ca+IxPBT2LvezDDAGOczqAW7f5lC6kPE/k7NhOKTxeotXGXVdH6LObbmF7pQpScMiqoxxbrL1eKoL
	nbqL2bBQTnzv94GdZzQniku27WqoOBLHoL3Eme0aAelG8RTvllMH9Kz9Up8ynHV5pIoIEagS4EPIl
	84dFHedUC0dSMlDfGNnE/AXSe6q8juowjJe9LSeXKfGCpP750Vvq60yuXHtYp4s/WUT3bB5c8s5gS
	ijdpVaQhw9OjB3W0yoWjdw8HE62hW63Zu+efpLxoIqZ2ImbASZBCddeuYVUMlKbchdMQiCE3Gx6vQ
	tMktNG5U0BOtlPxMQXUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYAF-00000005gRr-2fYC;
	Mon, 07 Dec 2026 12:49:55 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYAD-00000005gQZ-09tg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:49:54 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AjRvU3090614
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 12:49:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=; b=RveZ5ujZdczMfKuh
	+klrCi//2VljpjMWjIlWOQkynvUIoUFZuKIsMrAiDJ+/027YdUMVQzfneCJ4HgOx
	Bzi5DRZllvUNpC5yY6yo6KU33OFDM9CYk8obNviwHr9B7L0iD2DyvzyoF7m1Qmfu
	DMWjaVO4XicKF00x/0mPbaJBBZMaB/FKeCVNC6BQF1W+SCXgMXEz+q8aJoPjU703
	LN6iB/r+ynfsCNaE0ctK3KcG0Qw3PZuBauPbS7vFi5J7tlr/aH5TfhBN3s1Zci3V
	jOMXyayg0oGl6Pug71KqKye/IuLfwb39PWKmyC2qr/JQzl2WbwVq+v7Z4Zw7E4mw
	f35S9A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayggw7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:49:51 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55b9c41fc3cso6376341cf.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 04:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647791; x=1797252591; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=;
        b=WU6rKlFB3Zyyy7jtO5BXT6zeZGwLCFvhRcrOTbzCy82/tSEL/1eZ0u5l5GGxtKhr12
         9zdim9wwXCj/JpE4X3ksldZGUBftTteO3y3MtXAlqL0JRAa1Hos2NtOrv/t2wlYCs0xl
         FyJSc6eUVWtjx3v5vyV9HNZmRicNQ7YiXChV3DMU2VzlEt6BM3se/2NVtQP7DHJzQ2AZ
         8oyGoY9C3/tgh845UGxj0Iq7/NfZ0eJTwsHCW4gVlHUuYMP/8vUe/XRb267VsiSJUWzV
         bIwfESrCzLc+Yf45arChLBJigg4a5H1/k4tJCQYzvoS817zrnlyCXwqfEUKckVItCWGp
         06JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647791; x=1797252591;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=;
        b=G9S4/7nEdNi/38uc2Pt34EbJlxY7pMqB2IIDzwslmHA5guKaSHI9WNG9WLxcoMD4L9
         QQWSkyXDMOXaGUsqDXbd8wQN/k4KN6cNhz7ABVBx+CLOFN7qNfO9XZUPi7dp1nJ0X7ZO
         eBabCFuoenUonWRXLPKyVClzkH4BAyiexIwLwm7/bOi9abyJCsFr+hVmG2tQ8BnpnmSx
         CAjMu38aYuy8hNMrcdC0jdierqV/Jw5p8V289RwMeYq//YsQZiAnn58/fiRgiykb0UFO
         +HGlLJ1pSP/9PrURSNjrRKb78zM/+6M4SqYbl9R+pSISMf892JpCOlNZDN5Ofz4pwcLS
         kN9A==
X-Forwarded-Encrypted: i=1; AL+hErF3ABM7VoHcWt1REExTe3i+3qVlfdp+A7aZNaEJDJSLQtCLpCXPPuzw/O0IxX5UfDRbsdh6iqfYaDxGh2qlQNl/@lists.infradead.org
X-Gm-Message-State: APuU4Z/ph3/23RtPo+C+rD/JfH1o/NDTIr05/mzdDSxIZHT6g++BXmE4
	ZziHRj1xIWpZniAC4T5KsFDURsSGMB9bWU1EWL9anJRZqQoh1l2F7BnRnPlBbp79bhudpNP7Iyd
	HFGdY+x4OcFJRPhtjBoLKR9WLfdMUG3rzMT2fLugVMfA3CO5ZbTiBXg2yNme98T6EbqvIyqUrmt
	4E3Q==
X-Gm-Gg: AZFdTZfkUSxZ0xvMyO5LnPB5/Ij8rHFU9nNHgTj4klUmwyZS4Mm2DwtU8TtlRTmIlwS
	YA2msLgA7noHeHuFmTCYfIbJDFILCVefNyaxAZu7OW+otjEzHTfqO7q9pJzgNlB3r4G/rDYOKFl
	PvPuHJVxkUwLLeLeOWliD8Ws5KYfbDpd9tIwWe/OZ2jek3skl+w3VRFo5hzivtK3Q9iU7YM22Wi
	sShBpDfwpDqinxAe6apR1vJiqrU0dA6Mkkjhn04qYVAMVaCvtNf8KMpKXy3iJM7ddbOjiwJUcJU
	dXY2DIhQD8GBIeQ+pennWtWc0drExNJSysudkbAW4xqFHnb4B2B6FH4tboSFvUMePteJFlUyD3n
	TsmBHSf62NshxNYdG7E16Uv8ugPtMw0uv2r4a2goCuYzkI7lE0IyvkFl3a+z555QayvLMQQ==
X-Received: by 2002:ac8:6890:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e45ec0193mr123371911cf.0.1796647791104;
        Mon, 07 Dec 2026 04:49:51 -0800 (PST)
X-Received: by 2002:ac8:6890:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e45ec0193mr123371531cf.0.1796647790659;
        Mon, 07 Dec 2026 04:49:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380adasm421372466b.15.2026.12.07.04.49.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:49:49 -0800 (PST)
Message-ID: <41651753-9fbd-4559-ab1f-ef7bf130e2be@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:49:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v28 10/10] arm64: dts: qcom: Add psci reboot-modes for
 talos boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Song Xue <quic_songxue@quicinc.com>
References: <20261127-arm-psci-system_reset2-vendor-reboots-v28-0-da05a33b08d8@oss.qualcomm.com>
 <20261127-arm-psci-system_reset2-vendor-reboots-v28-10-da05a33b08d8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-psci-system_reset2-vendor-reboots-v28-10-da05a33b08d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXxIh4h0IInURn
 052nQp2+q0WDPmYl/AAVtMOTbHQhQqLPyIHq6Ac8PLGoVmE4+f4mIAWbGf3gyWXVljZ8ZP6BeKS
 o22HJd4QZ37ug1ku1UIzLcIzwJ/EJMCfVLMErj8127Y2nJSUa0gUx7Nnq5VOgFAs6Il1lWhAoAn
 aRvrnlE/eUOKH6J53jTPjYFJa1KLS21DObUJQLYFJzRASa8u+jTmlNBQ6OvarjljDMIInteDT2O
 P2ogT5PdRgeAC/q0E4/JuvukchqTeHwqgsiglFB7fGbIiVU4IrqqYX9LjUIu6gGFTRDpDFk2l/F
 gkygq85irYk2GoH5sgwQpchFZYIfBMub2y/eo+AA62NYd7wBrc5BJTuZkrQfEdyP0r9upQs6xB+
 gSPzupVJ/hdQSBSHAzhfVbFMjKR3eBa+RQWA74WXakaoEKORJ4nI46EiX9CW8wYJvFsSAZyz2Am
 Hl7dqm7DnyaFT/SpMUA==
X-Proofpoint-GUID: cC0UgGB3hBQaHusg_A-_PM2ic4k3aHia
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXxflplUgFCKpK
 fj32mKK/yFDEq/Q76ctBhXnWV/ykfhx1MxCfmZM4wpPivE/WNlPNxLDfApeake6PEuE7zj2Jl3Y
 LGlvMrc6bwZpfiWOaNEQZHHOe3UCvaI=
X-Proofpoint-ORIG-GUID: cC0UgGB3hBQaHusg_A-_PM2ic4k3aHia
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16ab6f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=gQIYao0s7bsbNDOa_IgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_044953_196517_B790804A 
X-CRM114-Status: GOOD (  14.11  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 3:27 PM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for qcs615-ride, for use by the
> psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via the
>   Firehose protocol.
> 
>   Support for these modes is firmware dependent.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Song Xue <quic_songxue@quicinc.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

