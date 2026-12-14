Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955C1606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=heL5DBTD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zG9vAXy9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kOqamzNgI8hJKjjkM8hBF1C2xht8zG1N6BA/8mJKRO0=; b=heL5DBTDwsQlpl
	lc9KcQ1B6RAhuJxiOSNGlMKzIouArULedXgXDJxQ6TIylIRxB3EBEaEWtY2sFlLVm/jtjbsY94gvI
	DcDrAvvqYuTKYxPxVxmeTebhe/CdfPMKNUmFT8RPpVBI72CJr5hKwX9fNzljbX0rrQNkZOhN5ZrQZ
	KNftk63oeXwPhVIJNI34zpAk/I5i0w3lvR1EDFGPPkQbQtEkcqG+NiOaSzGXxZckkYylCdL6Y09Q9
	d/R1lzJP3FO0ov87IKx1NMQcMUgvgIm5ov0OqS1A+/oIj53wwW8pFLl4nfOZOXYCevFG5oByhCjy2
	Zz9vvANF2NkKyk7G4bGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvW6-00000005zCE-288A;
	Mon, 14 Dec 2026 02:10:18 +0000
Received: from mail-oo1-xc34.google.com ([2607:f8b0:4864:20::c34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvW4-00000005zB2-0pEX
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 02:10:17 +0000
Received: by mail-oo1-xc34.google.com with SMTP id 006d021491bc7-71b30ed75a1so1915613eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 18:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214215; x=1797819015; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kOqamzNgI8hJKjjkM8hBF1C2xht8zG1N6BA/8mJKRO0=;
        b=zG9vAXy9JVPNIrFA0cFdpAzjnZxwz84mVAlTDbS2IFJyFZW44kVTxSG9GFeWyd7fP5
         KORrwOqyCMApC4R9+ZGJz+dwhxRLR78cgx0JUHYCLLGiDiHlHsnDRvYx+62zEkFSFtPV
         zFhIyCGDMcSXJU5N4vjwKOSS4hr3dbQcs+dOeJuvOKHnYrISqbsgACp14ddMUNv8WHsG
         1hd7+2CqCiHBAIXhSlopVwfX2QAJ2pZ3Ah0Fcfv+dAWVWu6eZ5UEXj0FXZfsHHj5bHlf
         dydlyDGs79yPDbapsa9MkTFThCROB/RnmjaX26c+tjJ4sZsR+4TZFayWj8Canc0/7Y13
         TK7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214215; x=1797819015;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kOqamzNgI8hJKjjkM8hBF1C2xht8zG1N6BA/8mJKRO0=;
        b=xRIHldPQTD/q7dPe2ArXQaPRteY2t75mdfqI+B1L9420UA3jBRU854lIPK0jbqEwdE
         VTpErMlrxrE7H/HK0qkscqRC39ZWHqgddIOuUBMjn80DGkLRhKEGCv1VKMSXrMH09z3t
         bXhRjP9WPjYCX+SvZj8YbbbgJlJu8Y1CWiTnhoujRGY4oRsYi3EXS+9aaOCLicDT8kAR
         1DZjvBgOCtctenYKztHZuMF4J2OfdRVibAPtbEXdVwJ5OJOs1GnSLOnn/3PDs7Q+80d/
         GtigYXxqUsH63fbPOJUL4jf9VhQR2Q80NcaZst61hMEYnWVwnjrqb+maPTMMftSx9BTa
         7VUA==
X-Forwarded-Encrypted: i=1; AL+hErEk/p6Dr5hccb8kFaBhfYSDniyNBzFOl3O3t7Oo4xIsq25n5dgk8xwFp4rgDYKS/vq7RCw//ksXCEWHYyADzuL9@lists.infradead.org
X-Gm-Message-State: APuU4Z+n1UXUBOP0wVlPXpLxWN11zTQGuEqQWj+C/upF4ESffwaplmcI
	6m8KjsfEal8DqXh9saut4NVA2mJkOk98n+0xPxk4iaGLMlJedpkZ0/wb
X-Gm-Gg: AZFdTZcynkpCGEg4mzYGj+WSEbRtHgbevuGQ0lkWO6Nt3vXM9M4Fu1lPYPUYB4i4Vjr
	hw1Tmof4kStv3bxFbpi3JN5on3JHxBhcht6PI1Q8O68JOT3Ufm8JrOm6bEc1Ad9/GhiAtgjIt64
	SZIhvE4vOGEfOy2dQpFiOs73/xQPdamZy2azcr8Vfb/TFFmM/FlyOtibVaLh25SFFus1gY/mVVx
	JZjpQ8kYpVCiAzLo1zbx5tobqLKeULl1SIO7Xj3UQq0yXwJpncoQdTLHGBZLPflf5vQZ3SyZvr2
	6Uci5jiIUpj2cLwSv2iFZhsEcgtlF1kGI4KLO7EOHJ3MSFBDspArEVJX2he4HqBv+TCLHi/sxGk
	soLWQ1SpyL+fLRD/puDw4kT5IEF23mZu5JVyJPwSOaVmgwqnWpKuRSvApiksB2KVMdsSNNRn6d/
	bwaGAP/m7hxE5BtHgekr2bB18DSvM5DOVxYDPCij3fVEf+lV73npZYBPWyzub+NEOHSI/YKPEGV
	ZBHQ3dlv95mix5WO+z+ietBzwwV5c4uUpXX9elUZbyG4UyneTvF02kWn1TeIfZ1QtEgy9xGb0y7
	61M5BRUhmD4wh8zo2Ob76eDj47xHX5pIcuXIxOVu82nyNACzd78HkVP1bsayF3bz7A4n0jeGGJa
	YQWouMBW3gF5X35rE4QiTzo8m1ewhmw==
X-Received: by 2002:a05:6820:a09:b0:70a:4053:52d5 with SMTP id 006d021491bc7-71c621cd40bmr5443041eaf.10.1797214215101;
        Sun, 13 Dec 2026 18:10:15 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm6366938eaf.3.2026.12.13.18.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:14 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Jason-JH Lin <jason-jh.lin@mediatek.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Paul-PL Chen <paul-pl.chen@mediatek.com>,
	Zi-Hao Huang <zi-hao.huang@mediatek.com>,
	Olivia Wen <olivia.wen@mediatek.com>,
	Fei Shao <fshao@chromium.org>,
	Chen-yu Tsai <wenst@chromium.org>,
	Project_Global_Chrome_Upstream_Group@mediatek.com,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 0/2] mailbox: mtk-cmdq: Fix error resume address and early task completion
Date: Sun, 13 Dec 2026 21:10:12 -0500
Message-ID: <20261214021012.2367474-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201112707.644513-1-jason-jh.lin@mediatek.com>
References: <20261201112707.644513-1-jason-jh.lin@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181016_248341_2ECE81F1 
X-CRM114-Status: UNSURE (   5.67  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to for-next branch, thanks.

[1/2] mailbox: mtk-cmdq: Add mminfra_offset to the error resume address
      commit: 5a131f7354f1
[2/2] mailbox: mtk-cmdq: Wait for GCE to take the chained jump
      commit: 57d326fdf9a7

Best regards,
Jassi

