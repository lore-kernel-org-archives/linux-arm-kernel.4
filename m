Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA3E5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 13:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wu45MXLc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=RW+FvQcY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TYsKOO2QHQt099/yOeUU+Fn4xGgs5m9AUVLR6TMleJE=; b=Wu45MXLckpt3sl
	Ze1/2mgXcodSbZSKAXNjGXU+T+nlHjR4MXbRJxTkKEWFcRll3jYfeHvTbTibQdvAt6xnBYePsmu34
	Ym+0vAOxIoT/m7XpRcijnrNt6L3kx7fxtAHy30Je2JlehMiGadt+8oxGYnlM+lxy0GR+fWljyuSDC
	KWYm62DguLiPTBU4GbciBgPxyuDrGsbw48C+sBxz38YbB2JjSWuw2CgkC9vdLNfJxI5wZ+i7ZG7nl
	HeR0smxiZuV4Ho3L1uU2XU1FnFfl5K4vuH3SL366q0wN39nfintrCbb7AOf3N5PaklA6H1Ezuyeo2
	7/+6yTHfTrLsPYYYrfuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgM68-0000000DRKp-2XmR;
	Wed, 23 Dec 2026 13:09:40 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgM67-0000000DRJc-1Ggr
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:09:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=TYsKOO2QHQt099/yOeUU+Fn4xGgs5m9AUVLR6TMleJE=; b=RW+FvQcYxaAnf8dQa69nT0gF6m
	o2pNcVaBuf5KnKxFYECa/orjS4rc1HlccSlaIffDkiu0P5VWJ1wGytMQmCIzgzDF10yXJc2duyVoT
	3yztA8FOlvM737siDPmWpXSaHF4XBpCDEbrlvm0O6vgwA0gzeEiRRgeFQHlX/zo0aofltfvAT1xUq
	RaSJKdjdy+y6CXYEdczwi0kwWI8e2yChds6vSHZRMoS9uoqICib/vegRBrasOSCb1ts+9k8iWX9CE
	XXXvyOEem9RYIb1BsGAmdltSgbPuNiSe/d3fkQr5boXtOJXdPBLdFVkQtyvq1chxd7HSI7xvTMTtq
	/U28Jk/A==;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgM62-0000000CGSM-3lxz
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 13:09:37 +0000
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so5582155e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 05:09:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031373; x=1798636173;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TYsKOO2QHQt099/yOeUU+Fn4xGgs5m9AUVLR6TMleJE=;
        b=XTPEDDDR/vvF3fXGkoF1xWNAhi+XvHt1od5KeZpuJ6fa2L51HkkqFBomlbCj49fLrD
         joacQBRILufjdz1+K1pv7/Ia/N4n9mjfGRAdk8SdywCu0inK5+udB3P8O/sIhg0BbGkq
         UigHiS54vevzObf/cVgWj9YmRby6ncMhj9Wofdu8aHSSAtV6W3FiQKhMa/OvOBnO9a7p
         nOq+R9fNOXsa3yTyc7Dh+0BlHsZmIy/SUsNBFSifsICTT2vEKnhPJh0sTwQmPDlWH7we
         tZtvD2lpc4hDtzlyJ7qCPIOB6BVikjdyC0C3Pd4OjRA0Uzc6DKjZdDboYUqFghZJl8/7
         jICg==
X-Forwarded-Encrypted: i=1; AL+hErHBeyCNVL0x16kYfZvaTg6UTtP3xyaV57yPO3SB3RtlezTXTGcRA1AgojnhT+cEa0u6gcoFSDYwZjzs86ecadIF@lists.infradead.org
X-Gm-Message-State: AB4q+uEHrcpTOLgV/a1xsSZtLjQNIIuvPm9fy560AHuKAvu0f61OPsFy
	GOOcSoi3X4YCqcgOASJKzXSaRM5zGBpOyxnJyjRdTJup0rMntj0fgXsd
X-Gm-Gg: AZFdTZd5arHR/cVvcEQJuvT2W8iL6P5HL9tmdz1JeduF0lunoX+BVzTSTQhKpnrzN0X
	7GBsJW4mPLNLExGZbSc8AI+6xXcOn69gZFJs5eg5E69x6eGCj0bCFyy9dGz6vub+a/KMhtdOJj9
	8j4cHJt4ks5ZqpmxK0rKmMCgd1TrBBYG4hPxeWwV29j/4Lw/MSqLfTlnsnk2E3EcUXE4Fb9WjZj
	bf95kC5WTFLljafwFd06lW25rC01LW14ED0VxIizH2Jxf7DVHh/PzWBPhTRiGb8uaRqlbAjm7jA
	3ugue8TokOb6/AqOLySdA0WIc/KfWv7LZuu5G3rfUsYcCoSlKa2rbzT8y9ximLu1iDDT6zODgYy
	iRNhw6+ULZpx8tQJJdq4FydOuG95Kh1W7LfKAIHPY8fBpBDy0Cc8yWdBbKMvvKCiTYOquRAbr3h
	g/BXhthuvw3+IbpbC7GEFGAX+FxvKyBetu9betX7e2xWgCJ29XNNGgIrMN4jdSavHi/reL0kH/r
	msJVEIEhVHdbjtL6DosC7qXC/eiuO8IhcZOFPxIX1mr8c35s9SlP0H7Nz37M+5FnQvw6rWRCnNZ
	abbvM37JntIVyksV51NGjoVqXL0/cYtJh4SkjGHn4x2f6SFEOXQjXVmtUDJEMDlj8U83+92LSXJ
	S67qWMWua51alb/LwPk9/uwJKRXesERDh+SBa37MiklaWVQ==
X-Received: by 2002:a05:600c:8b74:b0:4bd:c248:797a with SMTP id 5b1f17b1804b1-4bdcf88f629mr99358095e9.5.1798031372727;
        Wed, 23 Dec 2026 05:09:32 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm190787325e9.13.2026.12.23.05.09.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:09:32 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT v4 00/13] clk: meson: gxbb: let CCF drive the HDMI PLL and the VPU VCLK tree
Date: Wed, 23 Dec 2026 13:09:30 +0000
Message-ID: <20261223130930.1093677-1-tanure@linux.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_130935_303163_88B472FB 
X-CRM114-Status: UNSURE (   8.61  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.9 (/)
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
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ronald,

On 22/12/26 21:50, Ronald Claveau wrote:
> Tested on GXL Khadas VIM1 HDMI.

I tested v4 on a Khadas VIM3 (G12B) together with your DRM CCF series
[1], so the G12A set_rate paths are really used. The black screen from
v3 11/11 is gone.

The HDMI PLL, vid_pll_div, vclk and the ENCP/HDMI TX clocks give the
right rates for all 13 modes I tried, from 27 to 154.19 MHz, DMT and
CEA, with and without the 1000/1001 rate (DCO from 2.967 to 5.76 GHz).
clk_summary, meson-clk-msr and the mode pixel clock agree each time,
and the picture is good in all EDID modes.

A small thing: the commit messages of 06/13 and 11/13 still say "Add
CLK_OPS_PARENT_ENABLE", but v4 no longer adds it.

I have no GX board, so this covers only the G12A patches:

Tested-by: Lucas Tanure <tanure@linux.com> # VIM3 (G12B)

[1] https://lore.kernel.org/r/20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr

Thanks,
Lucas

