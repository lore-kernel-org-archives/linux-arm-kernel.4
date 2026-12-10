Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 018BC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MwDA6R1i;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KWkNsI+X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WlsvBbj7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I1iM1FsK4Pf12bEp3odvjR/8Ivv06U8ASmXSn3UUIoA=; b=MwDA6R1iALeLOG14P040agFwyK
	Zh/0UOFKsfgnswqyPApegAqM67u/sNxrLxHEJYaBgiAkYJ6jU0WwyxCf19VLX05+vteJB2dRZyaU7
	DYP0+Upfj+EJdgV+fwRVFmAiZ68UcrG03bnvHj3oZeCpSAPjvEB6WziUaR7xobUjThMJ7m5Q6s2oc
	TCndMxloi3bzwAkrLjFFXJLMEmN/ADOZaBm1mwRsvUq49LiQeMFNGcjaArmDoJsBRyZX4GwcBhJ9v
	8DYAWH+D1WsR/KP4UbYYKXWGQGubiuzgYRqQ6EpkpYYZWIJZ2bzvq9HoIYYuzY8rUyn1XifrVKhCo
	XdoKz5bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbyU-0000000EeOI-296q;
	Thu, 10 Dec 2026 11:06:10 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbyL-0000000EeIB-3f8A
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:06:08 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J1k83177849
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:06:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=I1iM1FsK4Pf12bEp3odvjR/8
	Ivv06U8ASmXSn3UUIoA=; b=KWkNsI+Xpl2JqDehOsjhBBq0myEVSVMYZ3bD+pE3
	OnL8FwOg1bE1KV0MnW1/XXpH1eC5S1WPvJDIi3Z8zfuZMjk9tVn7DMLJr5jsT8Bm
	6FMYbFtwOsuD33mjODenhzIw4jwospj0JV2OCizTUiTGebFj7fIcsUNSy2Znu8hT
	Od7WeKmCynUN/UZ16fMZ75xsQvrPTDsuh0a7W68tcx72Jg58lkNr2o7LhqecC8Vn
	MyFwSe6/1c67jIcVMMB7iPUS11uTU6qVTZIBqyoSMb0ixBAxqL7x1ANhHEi3Xuuh
	UOstZHLD3FEltxbW76O+HWQyacsrBBYvgmqHYRT/d3XkQg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8gtqu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:06:01 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55db3f05536so39664491cf.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900760; x=1797505560; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I1iM1FsK4Pf12bEp3odvjR/8Ivv06U8ASmXSn3UUIoA=;
        b=WlsvBbj7RZHyYntLYoWewOkR3fM5qk6FhP6wrfDv5LceaF67UYmjsk77hE7Oey8nYX
         YQXf/pLX1utq4fuE2rPWP/TU7cQMAdiaaJfCXqXm+RX6A95xTlfLkkr8H/SwUjfxlKdX
         vBsqQF7NKDWmZ5nq+0U+YMzPoZTsQuiJLSWwx+PtfidjFdH3SR0iswvh5UzD24rAElDO
         rEniGNK7IyEUfOl5iB/D79a5CbsjJs0BqHGbIeCYnbJxofZcHxywPfK4twtVQ6VY2jPE
         8+S9/hylgiNKoG8rWRyLXzOOF+WWLxYj+aDYmojQAjrMS7r57TwT4rtq8rfGZqwvayaP
         yxRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900760; x=1797505560;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I1iM1FsK4Pf12bEp3odvjR/8Ivv06U8ASmXSn3UUIoA=;
        b=OWh91KQXSS6OOVpilT88QZXhQUpPyEYzhhFbWUrU1BQJeyaZ1Wj5pgNnMlhmdds7fY
         xIs2UosGzKX6Vzz3nPv/ZOe5q/ZnoapbJDHU/l5oFESTX74nyz7355j3AS8arfh5lUan
         NJP3NFpJVtFGTuX3+q0uh1vgpFgTyLd2Ic2HqXSuMmzN043U8sdr3ZDv1NWgo7BnJEgv
         pKdXh0XcMH0waxIS9Uf5xdn7+hdxKfkb7BNIUrNZLiq+vVx2Gc7rRHfQVIrkH2eehrsk
         mGjo+mLktTX4l7g3xkHYD03RLE11+Vc2F3pGvLcVKqmyZbc9KAxctZepWnAY8k8pPxmE
         UNKQ==
X-Forwarded-Encrypted: i=1; AL+hErFp1AXz2oJ5uzGLWW0Kp41f1x+yom1S7vJfZLN60K59mrJz6hzhhodevoqgBjYGjYlkp4PkXs7mJ1Jp3H8MgiTH@lists.infradead.org
X-Gm-Message-State: APuU4Z/tPpX7Zva/oty/xIwyZJxZ34EYI8exr4Tw2v1XqhGeu9vTe691
	zVN2iUpp/d3MEZCu6AaRVrQJtzgiDkY+K67XHA2vfXIeryD/wuAQZfAoy7L2hMiYOE/buiIIVrL
	xeguMn1I9KXD71M7/IxsgoWXAznjJX1PhhakvrCJG/27iQzjisJHsCJ+BALDRP2K+kzVQmSdGt4
	14Ew==
X-Gm-Gg: AZFdTZd9BIR4HIChNJOBMpO8ONEnYXl9HG3PmvtJeZyJxrxIOVbQSTCsFXVdq+TBMT7
	D5U1PKHpj0qfNDNRZXZCxXg6D7Uzvl8oHxtNig2qNMmxVKySCYKUE0gw/kxhYQwWOH/coUtFLFT
	ga7NRKi4M1l7My2tRgFyJKfiIlkr6P8hHQSTXpAQkJvwkX1tuMLsZ4IA5PFAlUwLdKWH8meSTww
	0vDGgL3GnlxN7YqKGL1QkeYR/98Tyy360R3i9yi1l8p2YrmXOPHO5XmDi37AXkCUIsSmkh5gAra
	1oL002AC1z8BDG/r8JNTqe1r2GoLDsEJLGSIjQGDQTEH/bqOBP+kMTt2XqeKGJnymTtarx6xdun
	OGtUuXbsUA3WnsQT6KrU1fziDFyw2+5wXTqeUJk0RSSMpyPBr5wq+V8Yd8r2CPRE=
X-Received: by 2002:a05:622a:e4db:10b0:545:de78:a6f0 with SMTP id d75a77b69052e-55e7da31b14mr61755251cf.41.1796900760037;
        Thu, 10 Dec 2026 03:06:00 -0800 (PST)
X-Received: by 2002:a05:622a:e4db:10b0:545:de78:a6f0 with SMTP id d75a77b69052e-55e7da31b14mr61754751cf.41.1796900759292;
        Thu, 10 Dec 2026 03:05:59 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4e5613sm70935425e9.15.2026.12.10.03.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:05:58 -0800 (PST)
Date: Thu, 10 Dec 2026 13:05:57 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: abelvesa@kernel.org, sboyd@kernel.org, matthias.bgg@gmail.com,
        nfraprado@collabora.com, gregkh@linuxfoundation.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, kernel@collabora.com,
        Chris Chen <chris-qj.chen@mediatek.com>
Subject: Re: [PATCH 3/3] spmi: mtk-pmif: Set up the SWINF channel before
 adding the buses
Message-ID: <ztxdcxg6kjh4oamlvllt2bwap22ssld7ryopplnjszq2jkpxbu@do47w2rpmj3a>
References: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
 <20261210103440.11083-4-angelogioacchino.delregno@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210103440.11083-4-angelogioacchino.delregno@collabora.com>
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a8799 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=mpaa-ttXAAAA:8 a=QX4gbG5DAAAA:8 a=EUspDBNiAAAA:8 a=4eqBgZVIpIwkXIvt8FcA:9
 a=CjuIK1q_8ugA:10 a=kacYvNCVWA4VmyqE58fU:22 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-GUID: H8jAAXVilHFwHds6inXeJSdZt0RnNbeK
X-Proofpoint-ORIG-GUID: H8jAAXVilHFwHds6inXeJSdZt0RnNbeK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX8idFAawHMp4F
 w0CGJK8xLcLWq9SkO4tT3BxDl7KIOTV+7oipn7/ncWJfEeJvMf+zQGk0WtJZaZyQ4+7J1IIQwQq
 JlxLBWmOHJluj5NAy+/VmSKGK9lNyqgtAk1LnfFedZw/boSzKDRLZR+kcrjLa5pqOxne1D6fcxl
 dLmSLZbuaE15x+dICISSRc7Aa4xjnGsCz/h/9q7UyGhdl1/xnoMlGEfdlUmmPjIAf3W5jGiS0KB
 qerRpI8KKHy/kNJU1lhUukM6rav79QLTOnZstP/55OIMstI5Pk0S/7Er0hJiZvX+K9KyK2e/Gmx
 u/Y7/hG+aJkst7rhR/oCNqGUyvE/6HyaRJ0/bOyyGJgysU9zhWw+FiKDvHt+th52RO8xu/iMZsa
 3q1lATNIEzYsDfZvENZVqUXMx5HYq4JszmiAQ7jUOE5b9vi1AFhsoctv+M4Y4q9DeXJ7thldxWm
 SXOAVW/Y4E5aw4JL5gg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX9mZGEswJ5om7
 djv7T543gdDrYWroAOFPrFiCW4PHKmHuD3YU+Wy8BlGyR9ffGJuMySy7H8q8GAJOnDgkmBISScG
 cUuUHGPZfKB6iLASQ1gB3FTQuDe6pTo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_030601_907610_7E022402 
X-CRM114-Status: GOOD (  16.14  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-10 11:34:40, AngeloGioacchino Del Regno wrote:
> From: Chris Chen <chris-qj.chen@mediatek.com>
> 
> The SWINF channel registers are only filled in once all the buses have
> been added, but spmi_controller_add() already probes the slave devices.
> Until then the channel offsets are all zero, so the slave drivers that
> probe from there poll PMIF_INIT_DONE for the FSM state and write their
> commands to it: the reads time out with "failed to wait for
> SWINF_WFVLDCLR" and the writes are silently lost.
> 
> On MT8894 this drops the RCS ack and the IRQ setup of the MT6363 PMIC,
> which then never reports the power key.
> 
> Set up the channel before adding the buses.
> 
> Fixes: 078117963b2c ("spmi: mtk-pmif: Add multi-bus support for SPMI 2.0")
> Signed-off-by: Chris Chen <chris-qj.chen@mediatek.com>
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

