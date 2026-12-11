Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94214606A6A1
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mDwSy7XW;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOa7ZRl9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RovLmTDi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=; b=mDwSy7XWErezKj
	vmatE9dMsnnQ74cZwRCA6NKvQFroTxTtIVF6dEe6Je2vbw1+hfRkd94QicRMML0JzOuuXoI3Bh9pm
	CzCk2rLbU3ekiiMNnmLjOLg6P88UtKu7/R/XDziLp+z2VcdcNpvPwQGFnTpcsUxAfqiLEEKVQ5aha
	/jyU/WVFn5KwqQ01bwKKO+SovFVPXO9d30KtkJ3UKdC+zFce1kMcuAsogV2hocJd6GhS74xYLZiMO
	6z9tk3pgBrxa+df72E7/ZgarCrdzBcQZ6/W8Z2q0h0vdl5sxSA8SefvJIzTizgypNuNReLQv3tdXn
	B1xdTZAi5MbUl/Zf/w+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4g5-00000001WAy-0J3n;
	Fri, 11 Dec 2026 17:45:05 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4g1-00000001W7X-3hRL
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:45:03 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4Sog2013817
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:45:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=; b=ZOa7ZRl93TaDB4a9
	C8wnSnWyoCZftBAaFp7HkajRvN81RRCGyNmDAv68hQcRGmITurVRrAgMnNJo1FXT
	3GTdmXoPixqVblmF1hzdYn25zoWOM6lAIyjWLxeYD8+Z78fkMX29eHUqQjVudT+W
	Pt5cZyS6lodB1kNJnDH5hwi97/TxcNvkRgofERvGOqFiamsn6EIAW2e9GcBONbT4
	ps9RR+cHFLd6hRm3XpLfcz0N6aVK+JmgeAIPDOmDbVlliXQZVA2hp+9FoImgpuAS
	fg7ZMdxJ42Ljb+6SKBcRMI5FyA9fO7tWOEzfj0xQjJK+N5+i7jxgh2OCfpvJtiq9
	63pl5A==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8nr65p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:45:00 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0bd3dbdd1so740324b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011100; x=1797615900; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=;
        b=RovLmTDi9GPOusaQDwl0kktOvnG0sJoFIyQZ1orciKMtW5UiVAlxjvRe3E8AGP5/Oh
         XjLSlkmJNDVW0VrTKWdSj33RBHW9+QkcKvhAq2drDbkFQTtLJj2OhNKIJr1J9a9N43vy
         FYL4xAm5CmYW+4J0rSZV5iLWKpyokvX50/a59zmsycUlHEzSN61adskpZhYyJsoFU6pZ
         Mj/RnuzJs2NvtODQQ1Lpd3gtV66bVc1Z958zQereOrd/SEEPrp3OEQG/FBJF+c5rf6qY
         195SSH5ihEQz1n8cdiHzAoh6DSyUCHwEAj0AWfTPf0jAuE8N17yPIvnuivI7xpx8aYGG
         rw/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011100; x=1797615900;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=;
        b=Jc7dWSetdu5ds0VQK/OJDrC0xtsBR7IS1uJeSmUCy4pekcANqzjB0/1lefVOFDxvY+
         JyDPJtYO+j8KhVTJQ19tuZ/fbyD/0Bji3X15vdvHlzPvDJZdAkq2FPlFdbIDW+JE+o4p
         qABmV+cAsIL6FaDQU5jQopN+DfxxodcZ0g9XrL+X0bJt9w+r6UNcTNOVr78OTxRhrwST
         SzIip0utVVFpiY+yy0tBg9pTRGa4HaJFjiEbxI5sD+7DhIGXyT7Abo5qckn3DOSHPkvD
         0mzXoHV5cXfVFe8zosZcahRGD/aP4FzapKLz6Ef4jmNg2XZt0Ww8tSvdmlNbSXmJ4hoV
         bsZQ==
X-Forwarded-Encrypted: i=1; AL+hErFd4A8RCFEEh5WkT629nP37HyfOyz7r5kYMjWqgszLp+bKBnVQGnbCXsQWQlj2ahKTY2LboANaio0sitA7oYgaT@lists.infradead.org
X-Gm-Message-State: AB4q+uFE2va0GAn6wEjk+HQhM7iCHl2Hv7jEKQW8PNOglQ7Fq8dGLXmx
	qWBWtjgamkYQPK7gRtYpKeLynhOKHx6KOHzLurhzfuKzWlIYIMVCv5IGPmPenBmOdPS9m9rNvUH
	S6GOrdTXQC+so+/0rPeHF+FL4nRvzWy8HeQDg+VaJoDph+MrXEImrIgMmbwX0UUQ8ZcUNBjmfj4
	ebtT0wkbyrhw==
X-Gm-Gg: AZFdTZepEG6cWGg4QshivaRqGq1a0VDplJwSn34SiHuq/lO/ZzOFW8oIHjEhuhrHhtp
	WSRd9w0ArTJ1ES5QAViwROwgPsFYpw+lZpsLuYHaoepYBihlyRL4GSvi1HB7+LSbm6NggLxGe0K
	VrdI+Tp559xU2nTH/AaIPplQN+yRvE1bCY7x3Ke7+sTLt5TpT8IsHehOTAwUqBkNZFX1hDqFr/P
	un4dCC66OaFNMzHXK7HKhYEVx4JnM9iN9UWO1DGQ2gGApAjoXaMrhdl522hyBPy8gbQS4TwGp5C
	mx7Fc8iPyxSJ+eSJfnD/aS5B0r6E/wTsoycVDU1JeaYfk7qyh+dCJ0Az0vpu0Mqtao2LXVp1RCE
	ds7hQg7QG9pWK1JW+Kxhzznciny6naNnPSR8X7iEhwIfgeF9cYWbdu5REU5rV1H43SLKOAhxw8d
	6CnXQTs5A=
X-Received: by 2002:a05:6a00:1882:b0:8e0:d480:7fe with SMTP id d2e1a72fcca58-8e7c876b04cmr3571903b3a.55.1797011099717;
        Fri, 11 Dec 2026 09:44:59 -0800 (PST)
X-Received: by 2002:a05:6a00:1882:b0:8e0:d480:7fe with SMTP id d2e1a72fcca58-8e7c876b04cmr3571872b3a.55.1797011099111;
        Fri, 11 Dec 2026 09:44:59 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:44:58 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:31 +0530
Subject: [PATCH v4 3/8] soc: qcom: geni-se: Remove OPP rate reset from
 resource deactivation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-3-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
To: konrad.dybcio@oss.qualcomm.com, Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Mark Brown <broonie@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, chandana.chiluveru@oss.qualcomm.com,
        arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-spi@vger.kernel.org, linux-i2c@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=1581;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=FGIyERAqsbbRP7iGbIsgkZqrTT9D47Wyo/EcgKvWYMU=;
 b=BELVS9V5ux8x79goFZi6vpTWkvl9EZApXcj23pUY66QGMpB0MgarAek3jrQpiDCPOExlO4u68
 vXnMHLprKgpDIZ919YAf6SBhKcHz65efD0WCPEbRurtzj01bd63YWSA
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX5OWLtyh9JveJ
 qGZQK1Hs8pYkKujHBl0PqfwtzZvNztS5HW0a6TDDKJWqImFGYLkPMZ/cgpx9xMqT8pcVNmOSdCk
 8EH5St44LSKqefNfxMBW4Yba5Jy0u+I=
X-Authority-Analysis: v=2.4 cv=L5+I0OT8 c=1 sm=1 tr=0 ts=6b1c369c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=dehDsB7WAhqrwfXEkZwA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: QM8SVB9dvn-wlGK__8xpwT8Jf2_bQAv5
X-Proofpoint-ORIG-GUID: QM8SVB9dvn-wlGK__8xpwT8Jf2_bQAv5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX5IJYB3PnxoGW
 UkxVcHHMtGOIIa4ovcs8+yAh8ejZIEjMCOw76XaBwIU55gStcAuytmEmWEo72hWfAkQJX9Dd5r6
 Ri4WNlodKz5hE7gsr4cky6N5gdyXKt7kCw4/xsnAzcuNNAvCbmVqkZIsySRKqe1K5xC6Hp26Ji6
 eAHXdBOUHE16FpaZKir63g4/hhliwSPCe/adD9bXCtHAGn/AVxgGJAkFv6q4Y0XMGJBHNrdVt3Z
 Nd8BjPonFIuXy99oa2CPqKT6tAhNBzfF/7y/46PXrTXCq5b1Qj8D6X0ayiMzsKZ19pi2xvO0JMP
 Qmic16tK2cdmDbVJUZ/amNKzxmrJfmy0mpOWuDBwlQwFHxc662o9t4wOXiPAYQ40ecLSsbpHj+7
 He0FeW/eKZpeVJ8b+0wYklZQgCrgWwcE7u1LCssmDET6WsbidJWnCCXNz8MH1780k7TgOXuhlRO
 Mq6EUO/oSv4Fovkqj/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_094502_000721_49C93C7C 
X-CRM114-Status: GOOD (  13.92  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove the dev_pm_opp_set_rate(se->dev, 0) call from
geni_se_resources_deactivate().

OPP resource management should be controlled by the consumer driver.
Additionally, clocks are already disabled by geni_se_clks_off(), making
the OPP rate reset unnecessary during resource deactivation.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-geni-se.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
index b9f6183b68fc..31b525ea8f7b 100644
--- a/drivers/soc/qcom/qcom-geni-se.c
+++ b/drivers/soc/qcom/qcom-geni-se.c
@@ -1056,8 +1056,8 @@ EXPORT_SYMBOL_GPL(geni_icc_disable);
  * geni_se_resources_deactivate() - Deactivate GENI SE device resources
  * @se: Pointer to the geni_se structure
  *
- * Deactivates device resources for power saving: OPP rate to 0, pin control
- * to sleep state, turns off clocks, and disables interconnect. Skips ACPI devices.
+ * Deactivates device resources for power saving: pin control to sleep
+ * state, turns off clocks, and disables interconnect. Skips ACPI devices.
  *
  * Return: 0 on success, negative error code on failure
  */
@@ -1068,9 +1068,6 @@ int geni_se_resources_deactivate(struct geni_se *se)
 	if (has_acpi_companion(se->dev))
 		return 0;
 
-	if (se->has_opp)
-		dev_pm_opp_set_rate(se->dev, 0);
-
 	ret = pinctrl_pm_select_sleep_state(se->dev);
 	if (ret)
 		return ret;

-- 
2.34.1


