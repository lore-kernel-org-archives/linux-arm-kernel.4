Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5362606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 12:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DLeXTo0x;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xi2r9mCs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G5YvqSRnggb8IxjZRC5Ey3a7qh0KAXVexNW38TRKHJY=; b=DLeXTo0xUWlk1U
	pKp/3I8bBkOmPM64UVZidfwZdPFVx+r5elt9utyenXr7FmbdE2JqHyC9YTyOm8aae5cietYZjvEnl
	BnAEtrCCzAKM5vs3yboAjGHzyCag+l+Mn4araZcEsWgomp3aQGWFAGku4W1FP5aS69om3EToh9QR+
	NKL4xPDW1z9NJGl606Lv2jABRud19e54FNeEVVYnrPTa+6vv1nrtbpN11a8Tc55E69eWHtW3MzC5+
	Q0MvqEoOZ4C31vm3dLe0sWaFopbvgoTjsP2QL6Zmq+FqEYEESVHoaGgzseKEgY+IEMJKaQipmsUAK
	4H5zSYrL+9emyU+pI4sQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5EW-00000007UEC-2fwg;
	Mon, 14 Dec 2026 12:32:48 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5ET-00000007UBV-2nTd
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 12:32:47 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-33fb4680717so8162786eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 04:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251565; x=1797856365; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5YvqSRnggb8IxjZRC5Ey3a7qh0KAXVexNW38TRKHJY=;
        b=Xi2r9mCsgtqQMTEFCOGR7KVm1jFmaKyQRPRnTvp66XsQtVHpA6dMlmEDNA8NHSXfL0
         e2rVsmu7eOM6O4FEYw/1fYok7bogO/0UGjJHfQQkvYhVrCxbt8NUZ+DZNIuNliB8EREM
         pKb3OG2IIu94BsPNxd9xQkTfGpkojk98gDro3e/omfUH546KOIeSguEPgx86Qgjcff63
         V7Sw0XtdAnxM+l/XicXX+P9xcKM37aPNYgv3JFJ8Bv7ftFPkytx31rP9nAlPzP1VXkRO
         QPU5J1mT4rPEEWdjGA/mOSs17p2azOu3S3ouNPf2XD1TjE/+LqfbfNZEUpUShWZHUgEP
         zhxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251565; x=1797856365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G5YvqSRnggb8IxjZRC5Ey3a7qh0KAXVexNW38TRKHJY=;
        b=WufC1YKeylvRIjPp8cc6xLVhqhHT7JscxJ6jERpgZXhr0LK/pcQDzZ1UFYyvh6O+b6
         K/ejvI09FDtUsXW6MAVpZfbL+24p2nklyKycdDdrq8FzW+wtpsbk0thICQN/tmfi9rXr
         fK1/+0T14emT11pYxkfe43J6GXz6uPv8b/OGShO0yg+ePGUqJ87v+SjS5ezT1CE8Wt2S
         bGn6tYD/3nNgKG3Optk7rTwhlwLRgUwhMPjBxMo293IPF2hkHIyyEoVv3ZF6Yyo0S2Hk
         YqQlAmlNNSSGNhr+VKy+WfHCHDddGfr6ubTrTSPyhftxNHC6smIXjVITjrvAgv4zCego
         vP3w==
X-Forwarded-Encrypted: i=1; AL+hErGl9ykWGvk18OzPy7LP4sWiKFYH9L/pD/StwjM01AYIUQpTfvv19adlAxJiN1ePeLKx545kNp+Ox2BrlOkQHqvf@lists.infradead.org
X-Gm-Message-State: APuU4Z+XP2NVWviV9Ll9JEbZ2ruK8th0vi91LyBU+d49xHd/xkPtMDtk
	DYFXuy/2kpuwxMnYicIl42v3e8D7OASUIeFG4EWE1K8HSbg/Ir20fnOS
X-Gm-Gg: AZFdTZejht4/qQD3iEZjB91WRpEcS1SlmXAki7r2/aFci4lJ2eXUB4UGf4CumZUer3n
	P8ug+1FzQybilCGkPBZHCt2NfRDNUZANuuGi28nGnKAe61/WBfqqumn4xwhnbZM6ffgrGPkx1FW
	wIBSLjiLTpAv2t9y/01L9dzCXejl4cl7JHCToT/e0jZKbkAcRNJDe1UKQ2MT2UDwgDHBDPA5cXb
	KEHvSxH1flqBacy/tYGEzVypNXlEnNfFvi8G0hif3D393rCRzykWaH8im1t9xdpwM2li82PJCfY
	HjfQfDZQ8PSCh3yyMlkNNeydIpMZhB8DiRbryH9j7/UywxkCCw9CAqulWLsELBxxN3WaTz6C8Pg
	II42zpQnGXGcicGx/N9iBDWFkjIY2fNQH82cbCgni+RxoBn+Seox74XHkZ1SHckGiUNlQWWMoLQ
	6hCCbFrhxuvwfEyxj5OD8SCyoXt2/700/H9uNKroBQhzvWz+UmYnY/CcSNWj5EtgB38745Xej9q
	gr7KX8d6H+MddKT0AtddtPbaqrBp5xwRGkLrgpk5+3KJzJ3LMNuAohkZmn/zrAC7KOEqvZaEK3s
	DJYV7/tveohX2l0q33ECAs+hTP7jWamYnJ4BEGlk5mmM3nMeBGXV7s0qh2HyILiYGWCrHwNUkI5
	q+n8knv+qFl8i7V1K3Y/Q
X-Received: by 2002:a05:7300:3b06:b0:387:3032:8cfe with SMTP id 5a478bee46e88-389fc956fccmr7280914eec.25.1797251564757;
        Mon, 14 Dec 2026 04:32:44 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm31531636eec.19.2026.12.14.04.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:32:44 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Nicolas Dufresne <nicolas@ndufresne.ca>,
	Jonas Karlman <jonas@kwiboo.se>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	=?utf-8?q?H=C3=BCseyin_BIYIK?= <boogiepop@gmx.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 08/11] accel/rocket: restore the NPU clock boot rate before powering the cores down
Date: Mon, 14 Dec 2026 12:32:27 +0000
Message-ID: <20261214123230.1896182-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922080114.44662-9-royalnet026@gmail.com>
References: <20260922080114.44662-1-royalnet026@gmail.com> <20260922080114.44662-9-royalnet026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_043245_748985_F321B256 
X-CRM114-Status: UNSURE (   8.54  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor,

On an RK3588 laptop with mainline TF-A v2.16.0, on v7.4-rc6 with the
series (report in reply to the cover): five governor cycles of raise,
drop and power-off with three processes, and rmmod at 800 MHz, all
ended on GPLL at 200 MHz with no reset. In those paths devfreq had
already brought the clock down before the last core suspended, so the
restore here found it at the boot rate; I couldn't make it do the
lowering itself. With another driver that didn't restore the rate, a
power-off at 400 MHz reset this board (in the cover reply). The
shutdown hook wasn't tested.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, up to 800 MHz

Thanks,
Weihong

